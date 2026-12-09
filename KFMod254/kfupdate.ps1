# kfupdate.ps1: brings this KFMod254 folder up to the newest build on GitHub (yoyobatty/KFMod254).
# Run it through "Update KFMod254.bat". Only the files that differ are downloaded; nothing else is touched.
#
#   Update KFMod254.bat            update now
#   Update KFMod254.bat -Check     only say what would change
#
# How it works: GitHub lists every file of the newest build with its git hash. The script hashes the local files the
# same way (it remembers size + date + hash in System\KFUpdate.state, so unchanged files are not read again), downloads
# each file whose hash differs, checks the download's hash and only then puts it in place.
# A .bat or .ini file you edited yourself is kept: the new one is saved beside it as <name>.new.
# Files that are not part of the build (your own maps, your settings, logs) are never touched or deleted.
param(
    [switch]$Check,
    [string]$Repo = 'yoyobatty/KFMod254',
    [string]$Branch = 'main',
    [string]$Api = 'https://api.github.com',
    [string]$Raw = 'https://raw.githubusercontent.com'
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$Root = $PSScriptRoot                          # this KFMod254 folder
$Prefix = 'KFMod254/'                          # the folder's path in the repo
$StateFile = Join-Path $Root 'System\KFUpdate.state'
$KeepEdited = @('.bat', '.ini')                # files people change by hand

function Get-BlobSha([string]$Path) {
    # git's file hash: SHA-1 of "blob <size>\0" + the bytes
    $len = (Get-Item -LiteralPath $Path).Length
    $sha = [Security.Cryptography.SHA1]::Create()
    $head = [Text.Encoding]::ASCII.GetBytes("blob $len`0")
    [void]$sha.TransformBlock($head, 0, $head.Length, $null, 0)
    $fs = [IO.File]::OpenRead($Path)
    try {
        $buf = New-Object byte[] 1048576
        while (($n = $fs.Read($buf, 0, $buf.Length)) -gt 0) { [void]$sha.TransformBlock($buf, 0, $n, $null, 0) }
        [void]$sha.TransformFinalBlock($buf, 0, 0)
    } finally { $fs.Close() }
    return (($sha.Hash | ForEach-Object { $_.ToString('x2') }) -join '')
}

function Read-State {
    $s = @{}
    if (Test-Path -LiteralPath $StateFile) {
        foreach ($line in [IO.File]::ReadAllLines($StateFile)) {
            # sha, size, date, the build's sha of a file kept as the player edited it ('-': none), path
            $f = $line.Split("`t")
            if ($f.Length -eq 5) {
                $kept = if ($f[3] -eq '-') { $null } else { $f[3] }
                $s[$f[4]] = @{ Sha = $f[0]; Size = [int64]$f[1]; Ticks = [int64]$f[2]; Kept = $kept }
            }
        }
    }
    return $s
}

function Write-State($s) {
    $lines = foreach ($k in ($s.Keys | Sort-Object)) {
        $kept = if ($s[$k].Kept) { $s[$k].Kept } else { '-' }
        "{0}`t{1}`t{2}`t{3}`t{4}" -f $s[$k].Sha, $s[$k].Size, $s[$k].Ticks, $kept, $k
    }
    [IO.File]::WriteAllLines($StateFile, [string[]]$lines)
}

function Get-LocalSha($rel, $path, $state) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { return $null }
    $it = Get-Item -LiteralPath $path
    $st = $state[$rel]
    if ($st -and $st.Size -eq $it.Length -and $st.Ticks -eq $it.LastWriteTimeUtc.Ticks) { return $st.Sha }
    return (Get-BlobSha $path)
}

function Get-Url([string]$rel) {
    return ($rel.Split('/') | ForEach-Object { [Uri]::EscapeDataString($_) }) -join '/'
}

Write-Host "KFMod254 updater ($Repo)"
if (-not (Test-Path -LiteralPath (Join-Path $Root '..\System\UT2004.exe'))) {
    Write-Host "Note: no UT2004.exe in ..\System. This folder should sit in your UT2004 folder, next to System." -ForegroundColor Yellow
}

try {
    $commit = Invoke-RestMethod -UseBasicParsing "$Api/repos/$Repo/commits/$Branch"
    $tree = Invoke-RestMethod -UseBasicParsing "$Api/repos/$Repo/git/trees/$($commit.commit.tree.sha)?recursive=1"
} catch {
    Write-Host "Could not reach GitHub: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
if ($tree.truncated) { Write-Host 'GitHub sent only part of the file list; try again later.' -ForegroundColor Red; exit 1 }
$title = ($commit.commit.message -split "`n")[0]
Write-Host "Newest build: $title"

$state = Read-State
$want = @($tree.tree | Where-Object { $_.type -eq 'blob' -and $_.path.StartsWith($Prefix) })
$todo = New-Object System.Collections.ArrayList
$i = 0
foreach ($f in $want) {
    $i++
    $rel = $f.path.Substring($Prefix.Length)
    $path = Join-Path $Root ($rel -replace '/', '\')
    Write-Progress -Activity 'Checking files' -Status $rel -PercentComplete (100 * $i / $want.Count)
    $local = Get-LocalSha $rel $path $state
    if ($local -eq $f.sha) {
        $it = Get-Item -LiteralPath $path
        $state[$rel] = @{ Sha = $f.sha; Size = $it.Length; Ticks = $it.LastWriteTimeUtc.Ticks }
        continue
    }
    $st = $state[$rel]
    # a hand-edited file already kept against this very build (its new one saved as .new then): leave it
    if ($st -and $st.Kept -eq $f.sha -and $st.Sha -eq $local) { continue }
    # a hand-edited .bat or .ini: it differs from what this updater put there last time
    $edited = $local -and $st -and ($st.Sha -ne $local -or $st.Kept) -and
        ($KeepEdited -contains [IO.Path]::GetExtension($rel).ToLower())
    [void]$todo.Add([pscustomobject]@{ Rel = $rel; Path = $path; Sha = $f.sha; Size = [int64]$f.size; Edited = $edited; New = -not $local;
        Local = $local })
}
Write-Progress -Activity 'Checking files' -Completed

if ($todo.Count -eq 0) {
    if (-not $Check) { Write-State $state }
    Write-Host 'Up to date.' -ForegroundColor Green
    exit 0
}
$mb = ($todo | Measure-Object -Property Size -Sum).Sum / 1MB
Write-Host ('{0} file(s) to download, {1:N1} MB:' -f $todo.Count, $mb)
foreach ($t in $todo) {
    $how = if ($t.New) { 'new' } elseif ($t.Edited) { 'you edited it: the new one goes to .new' } else { 'changed' }
    Write-Host ("  {0}  ({1})" -f $t.Rel, $how)
}
if ($Check) { exit 0 }

$wc = New-Object Net.WebClient
$wc.Headers.Add('User-Agent', 'KFMod254-updater')
$failed = 0
$n = 0
foreach ($t in $todo) {
    $n++
    Write-Progress -Activity 'Downloading' -Status $t.Rel -PercentComplete (100 * $n / $todo.Count)
    $dir = Split-Path -Parent $t.Path
    if (-not (Test-Path -LiteralPath $dir)) { [void](New-Item -ItemType Directory -Path $dir) }
    $tmp = $t.Path + '.download'
    try {
        $wc.DownloadFile("$Raw/$Repo/$($commit.sha)/" + (Get-Url ($Prefix + $t.Rel)), $tmp)
        if ((Get-BlobSha $tmp) -ne $t.Sha) { throw 'the download is damaged (hash mismatch)' }
        $dest = if ($t.Edited) { $t.Path + '.new' } else { $t.Path }
        Move-Item -LiteralPath $tmp -Destination $dest -Force
        if ($t.Edited) {
            # (the player's file stays; remembered as kept against this build)
            $it = Get-Item -LiteralPath $t.Path
            $state[$t.Rel] = @{ Sha = $t.Local; Size = $it.Length; Ticks = $it.LastWriteTimeUtc.Ticks; Kept = $t.Sha }
        } else {
            $it = Get-Item -LiteralPath $dest
            $state[$t.Rel] = @{ Sha = $t.Sha; Size = $it.Length; Ticks = $it.LastWriteTimeUtc.Ticks }
        }
    } catch {
        $failed++
        if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Force }
        Write-Host ("  FAILED {0}: {1}" -f $t.Rel, $_.Exception.Message) -ForegroundColor Red
    }
}
Write-Progress -Activity 'Downloading' -Completed
Write-State $state
if ($failed) {
    Write-Host "$failed file(s) failed. Close the game and the editor (they lock the files), then run the update again." -ForegroundColor Red
    exit 1
}
Write-Host "Updated to: $title" -ForegroundColor Green
Write-Host "What's new is at the top of Readme.txt."
exit 0
