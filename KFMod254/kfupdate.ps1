# kfupdate.ps1: brings KFMod254 up to the newest build on GitHub (yoyobatty/KFMod254).
# Run it through "Update KFMod254.bat". Only the files that differ are downloaded; nothing else is touched.
#
#   Update KFMod254.bat            update now
#   Update KFMod254.bat -Check     only say what would change
#   Update KFMod254 Dev.bat        the newest test build instead (the repo's dev branch)
#
# Where: the bat can sit in the KFMod254 folder, in the UT2004 folder (KFMod254 is made there) or anywhere else, say
# Downloads: then the script looks for UT2004 itself (Steam libraries, the CD/DVD install's registry entry, the usual
# folders) and asks only when it finds none or several.
#
# How it works: GitHub lists every file of the newest build with its git hash. The script hashes the local files the
# same way (it remembers size + date + hash in System\KFUpdate.state, so unchanged files are not read again), downloads
# each file whose hash differs, checks the download's hash and only then puts it in place.
# A .bat or .ini file you edited yourself is kept: the new one is saved beside it as <name>.new. On the first run in an
# older install (no state yet) the script can't tell an edited .bat or .ini from an older build's one: it puts the new
# one in place and keeps yours as <name>.old.
# Files that are not part of the build (your own maps, your settings, logs) are never deleted.
# Settings: the game makes System\KFMod254.ini and KFMod254User.ini from default.ini and defuser.ini only once, on the
# first start. So each run carries what the build's default.ini / defuser.ini need into them: a missing "+" line (a
# package, a path) is added, a "-" line removed, a missing setting added, and a setting the build changed is changed
# too unless you had changed it yourself. Everything else in them stays as you have it (the file before is kept as
# <name>.old).
param(
    [switch]$Check,
    [string]$Start = '',
    [string]$Repo = 'yoyobatty/KFMod254',
    [string]$Branch = 'main',
    [string]$Api = 'https://api.github.com',
    [string]$Raw = 'https://raw.githubusercontent.com'
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$Prefix = 'KFMod254/'                          # the folder's path in the repo
$KeepEdited = @('.bat', '.ini')                # files people change by hand
$Updater = @('kfupdate.ps1', 'Update KFMod254.bat', 'Update KFMod254 Dev.bat', 'update.sh')   # always replaced, never kept
# the build's settings templates and the player's files the game made from them
$Templates = [ordered]@{ 'System/default.ini' = 'System\KFMod254.ini'; 'System/defuser.ini' = 'System\KFMod254User.ini' }

function Test-UT([string]$Dir) {
    return [bool]($Dir -and (Test-Path -LiteralPath (Join-Path $Dir 'System\UT2004.exe')))
}

function Find-UT2004 {
    # every UT2004 folder this PC seems to have, the ones that already hold KFMod254 first
    $c = New-Object System.Collections.ArrayList
    foreach ($k in 'HKLM:\SOFTWARE\WOW6432Node\Unreal Technology\Installed Apps\UT2004',
                   'HKLM:\SOFTWARE\Unreal Technology\Installed Apps\UT2004',
                   'HKCU:\SOFTWARE\Unreal Technology\Installed Apps\UT2004') {
        try { $f = (Get-ItemProperty -LiteralPath $k -ErrorAction Stop).Folder; if ($f) { [void]$c.Add($f) } } catch { }
    }
    $steam = @()
    foreach ($k in 'HKCU:\Software\Valve\Steam', 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam', 'HKLM:\SOFTWARE\Valve\Steam') {
        try {
            $p = Get-ItemProperty -LiteralPath $k -ErrorAction Stop
            foreach ($v in @($p.SteamPath, $p.InstallPath)) { if ($v) { $steam += ($v -replace '/', '\') } }
        } catch { }
    }
    foreach ($s in $steam) {
        $libs = @($s)
        $vdf = Join-Path $s 'steamapps\libraryfolders.vdf'
        if (Test-Path -LiteralPath $vdf) {
            foreach ($m in [regex]::Matches([IO.File]::ReadAllText($vdf), '"path"\s+"([^"]+)"')) {
                $libs += ($m.Groups[1].Value -replace '\\\\', '\')
            }
        }
        foreach ($l in $libs) { [void]$c.Add((Join-Path $l 'steamapps\common\Unreal Tournament 2004')) }
    }
    foreach ($d in [IO.DriveInfo]::GetDrives()) {
        if ($d.DriveType -ne 'Fixed' -or -not $d.IsReady) { continue }
        foreach ($sub in 'UT2004', 'Games\UT2004', 'Games\Unreal Tournament 2004', 'Unreal Tournament 2004',
                         'Program Files (x86)\Unreal Tournament 2004', 'Program Files\Unreal Tournament 2004',
                         'SteamLibrary\steamapps\common\Unreal Tournament 2004',
                         'GOG Games\Unreal Tournament 2004') {
            [void]$c.Add((Join-Path $d.RootDirectory.FullName $sub))
        }
    }
    $seen = @{}
    $found = foreach ($x in $c) {
        if (-not (Test-UT $x)) { continue }
        $full = [IO.Path]::GetFullPath($x).TrimEnd('\')
        if ($seen[$full.ToLower()]) { continue }
        $seen[$full.ToLower()] = 1
        # (the last time KFMod254 was played there: its settings file is saved when the game closes)
        $ini = Join-Path $full 'KFMod254\System\KFMod254.ini'
        $used = if (Test-Path -LiteralPath $ini) { (Get-Item -LiteralPath $ini).LastWriteTimeUtc } else { [datetime]::MinValue }
        [pscustomobject]@{ Path = $full; HasKF = (Test-Path -LiteralPath (Join-Path $full 'KFMod254')); Used = $used }
    }
    # the one played last first (just Enter picks it), then the other ones with KFMod254, then the rest
    return @($found | Sort-Object -Property @{ Expression = 'Used'; Descending = $true },
        @{ Expression = 'HasKF'; Descending = $true }, Path)
}

function Resolve-Root([string]$From) {
    # the KFMod254 folder to update. From: the folder the bat is in.
    $From = [IO.Path]::GetFullPath($From).TrimEnd('\')
    $inTemp = $From.StartsWith([IO.Path]::GetFullPath($env:TEMP).TrimEnd('\'), [StringComparison]::OrdinalIgnoreCase)
    if (-not $inTemp) {
        if ((Split-Path -Leaf $From) -eq 'KFMod254') { return $From }     # the usual place
        if (Test-UT $From) { return (Join-Path $From 'KFMod254') }         # the UT2004 folder
    }
    Write-Host 'This updater is not in your UT2004 folder, so it looks for UT2004 on this PC...'
    $all = @(Find-UT2004)
    if ($all.Count -eq 1) {
        Write-Host "Found UT2004 in $($all[0].Path)"
        return (Join-Path $all[0].Path 'KFMod254')
    }
    if ($all.Count -gt 1) {
        Write-Host 'Found more than one UT2004:'
        for ($i = 0; $i -lt $all.Count; $i++) {
            $kf = if ($all[$i].Used -ne [datetime]::MinValue) { '  (KFMod254, last played ' + $all[$i].Used.ToLocalTime().ToString('yyyy-MM-dd') + ')' }
                  elseif ($all[$i].HasKF) { '  (has KFMod254)' } else { '' }
            Write-Host ("  {0}. {1}{2}" -f ($i + 1), $all[$i].Path, $kf)
        }
        while ($true) {
            $a = Read-Host "Which one? Type its number and press Enter (just Enter = 1)"
            if (-not $a) { $a = '1' }
            $n = 0
            if ([int]::TryParse($a, [ref]$n) -and $n -ge 1 -and $n -le $all.Count) {
                return (Join-Path $all[$n - 1].Path 'KFMod254')
            }
        }
    }
    Write-Host "Couldn't find UT2004 on this PC." -ForegroundColor Yellow
    while ($true) {
        $a = Read-Host 'Paste your UT2004 folder (the one with the System folder in it) and press Enter, or just Enter to quit'
        if (-not $a) { exit 1 }
        $a = $a.Trim().Trim('"').TrimEnd('\')
        if ((Split-Path -Leaf $a) -eq 'KFMod254' -and (Test-UT (Split-Path -Parent $a))) { return $a }
        if (Test-UT $a) { return (Join-Path $a 'KFMod254') }
        Write-Host "No System\UT2004.exe in $a." -ForegroundColor Yellow
    }
}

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
    $dir = Split-Path -Parent $StateFile
    if (-not (Test-Path -LiteralPath $dir)) { [void](New-Item -ItemType Directory -Path $dir) }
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

function Read-Ini([string[]]$Lines) {
    # section name (lower case) -> list of @{ Sec (as written); Op = '+', '-' or ''; Key; Value }, in file order
    $ini = [ordered]@{}
    $sec = $null
    $name = $null
    foreach ($l in $Lines) {
        $t = $l.Trim()
        if ($t -match '^\[(.+)\]$') {
            $name = $Matches[1]; $sec = $name.ToLower()
            if (-not $ini.Contains($sec)) { $ini[$sec] = @() }
            continue
        }
        if ($null -eq $sec -or $t -eq '' -or $t.StartsWith(';')) { continue }
        $op = ''
        if ($t[0] -eq '+' -or $t[0] -eq '-') { $op = [string]$t[0]; $t = $t.Substring(1) }
        $eq = $t.IndexOf('=')
        if ($eq -lt 1) { continue }
        $ini[$sec] += @{ Sec = $name; Op = $op; Key = $t.Substring(0, $eq).Trim(); Value = $t.Substring($eq + 1).Trim() }
    }
    return $ini
}

function Merge-Ini([string]$Player, [string[]]$New, [string[]]$Old) {
    # carries a settings template's lines into the player's ini (see the top). Returns what changed.
    if (-not (Test-Path -LiteralPath $Player)) { return @() }
    $bytes = [IO.File]::ReadAllBytes($Player)
    $enc = [Text.Encoding]::Default
    if ($bytes.Length -ge 2 -and $bytes[0] -eq 0xFF -and $bytes[1] -eq 0xFE) { $enc = [Text.Encoding]::Unicode }
    $text = $enc.GetString($bytes).TrimStart([char]0xFEFF)
    $nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
    $lines = New-Object System.Collections.ArrayList
    foreach ($l in ($text -split "`r?`n")) { [void]$lines.Add($l) }
    if ($lines.Count -and $lines[$lines.Count - 1] -eq '') { $lines.RemoveAt($lines.Count - 1) }
    $newIni = Read-Ini $New
    $oldIni = if ($Old) { Read-Ini $Old } else { $null }
    $did = @()

    foreach ($sec in @($newIni.Keys)) {
        $entries = @($newIni[$sec])
        if (-not $entries.Count) { continue }
        # where the section is in the player's file: its header line and the line after its last entry
        $find = {
            $h = -1; $end = -1
            for ($i = 0; $i -lt $lines.Count; $i++) {
                $t = $lines[$i].Trim()
                if ($t -match '^\[(.+)\]$') {
                    if ($h -ge 0) { break }
                    if ($Matches[1].ToLower() -eq $sec) { $h = $i; $end = $i + 1 }
                } elseif ($h -ge 0 -and $t -ne '') { $end = $i + 1 }
            }
            return @($h, $end)
        }
        $append = {
            param($line)
            if ($lines.Count -and $lines[$lines.Count - 1].Trim() -ne '') { [void]$lines.Add('') }
            [void]$lines.Add("[$($entries[0].Sec)]")
            [void]$lines.Add($line)
        }
        # the list lines ("+" / "-"): the last one for each value counts (default.ini removes some paths to add them
        # back at the end)
        $net = [ordered]@{}
        foreach ($e in $entries) {
            if ($e.Op) { $net[($e.Key + '=' + $e.Value).ToLower()] = $e }
        }
        foreach ($n in $net.Values) {
            $h, $end = & $find
            $at = -1; $lastKey = -1
            if ($h -ge 0) {
                for ($i = $h + 1; $i -lt $end; $i++) {
                    $t = $lines[$i].Trim()
                    $eq = $t.IndexOf('=')
                    if ($eq -lt 1 -or $t.Substring(0, $eq).Trim() -ne $n.Key) { continue }
                    $lastKey = $i
                    if ($t.Substring($eq + 1).Trim() -eq $n.Value) { $at = $i }
                }
            }
            $line = "$($n.Key)=$($n.Value)"
            if ($n.Op -eq '-' -and $at -ge 0) {
                $lines.RemoveAt($at); $did += "[$($n.Sec)] removed $line"
            } elseif ($n.Op -eq '+' -and $at -lt 0) {
                if ($h -lt 0) { & $append $line }
                elseif ($lastKey -ge 0) { $lines.Insert($lastKey + 1, $line) }
                else { $lines.Insert($end, $line) }
                $did += "[$($n.Sec)] added $line"
            }
        }
        # the plain settings
        foreach ($e in $entries) {
            if ($e.Op) { continue }
            $h, $end = & $find
            $at = -1
            if ($h -ge 0) {
                for ($i = $h + 1; $i -lt $end; $i++) {
                    $t = $lines[$i].Trim()
                    $eq = $t.IndexOf('=')
                    if ($eq -ge 1 -and $t.Substring(0, $eq).Trim() -eq $e.Key) { $at = $i; break }
                }
            }
            $line = "$($e.Key)=$($e.Value)"
            if ($at -lt 0) {
                if ($h -lt 0) { & $append $line } else { $lines.Insert($end, $line) }
                $did += "[$($e.Sec)] added $line"
                continue
            }
            # a setting the build changed: changed here too, unless the player had changed it from the old default
            if (-not $oldIni -or -not $oldIni.Contains($sec)) { continue }
            $o = @($oldIni[$sec] | Where-Object { -not $_.Op -and $_.Key -eq $e.Key } | Select-Object -First 1)
            if (-not $o.Count -or $o[0].Value -eq $e.Value) { continue }
            $t = $lines[$at].Trim()
            $cur = $t.Substring($t.IndexOf('=') + 1).Trim()
            if ($cur -eq $o[0].Value) { $lines[$at] = $line; $did += "[$($e.Sec)] $($e.Key): $cur -> $($e.Value)" }
        }
    }
    if ($did.Count) {
        [IO.File]::WriteAllBytes($Player + '.old', $bytes)
        [IO.File]::WriteAllText($Player, (($lines -join $nl) + $nl), $enc)
    }
    return $did
}

if (-not $Start) { $Start = $PSScriptRoot }
Write-Host "KFMod254 updater ($Repo)"
$Root = Resolve-Root $Start
$StateFile = Join-Path $Root 'System\KFUpdate.state'
$Here = [IO.Path]::GetFullPath($Start).TrimEnd('\')
if (-not (Test-UT (Split-Path -Parent $Root))) {
    Write-Host "Note: no UT2004.exe in ..\System. This folder should sit in your UT2004 folder, next to System." -ForegroundColor Yellow
}
Write-Host "KFMod254 folder: $Root"
if (-not (Test-Path -LiteralPath $Root)) {
    if ($Check) { Write-Host 'No KFMod254 folder there yet: the update would download the whole mod.' }
    else {
        try { [void](New-Item -ItemType Directory -Path $Root) }
        catch {
            Write-Host "Windows won't let me make $Root. Right-click Update KFMod254.bat and pick Run as administrator." -ForegroundColor Red
            exit 1
        }
    }
}

try {
    $commit = Invoke-RestMethod -UseBasicParsing "$Api/repos/$Repo/commits/$Branch"
    $tree = Invoke-RestMethod -UseBasicParsing "$Api/repos/$Repo/git/trees/$($commit.commit.tree.sha)?recursive=1"
} catch {
    Write-Host "Could not reach GitHub: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
if ($tree.truncated) { Write-Host 'GitHub sent only part of the file list; try again later.' -ForegroundColor Red; exit 1 }
# the build's name: the top line of its file list ("# Build of <date>"); a commit that only changed the updaters keeps it
$title = ($commit.commit.message -split "`n")[0]
try {
    $list = (New-Object Net.WebClient).DownloadString("$Raw/$Repo/$($commit.sha)/$($Prefix)kfupdate.list")
    if ($list -match '^# (.+?)\r?\n') { $title = $Matches[1] }
} catch { }
if ($Branch -eq 'dev') { Write-Host "Newest test build: $title (Update KFMod254.bat puts you back on the normal one)" }
else { Write-Host "Newest build: $title" }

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
    $hand = ($KeepEdited -contains [IO.Path]::GetExtension($rel).ToLower()) -and -not ($Updater -contains $rel)
    # a hand-edited .bat or .ini: it differs from what this updater put there last time
    $edited = [bool]($local -and $st -and ($st.Sha -ne $local -or $st.Kept) -and $hand)
    # an older install's .bat or .ini this updater never saw: maybe edited, so it is kept as .old
    $oldCopy = [bool]($local -and -not $st -and $hand)
    [void]$todo.Add([pscustomobject]@{ Rel = $rel; Path = $path; Sha = $f.sha; Size = [int64]$f.size; Edited = $edited;
        OldCopy = $oldCopy; New = -not $local; Local = $local })
}
Write-Progress -Activity 'Checking files' -Completed

if ($todo.Count -eq 0) {
    Write-Host 'Files: all up to date.'
} else {
    $mb = ($todo | Measure-Object -Property Size -Sum).Sum / 1MB
    Write-Host ('{0} file(s) to download, {1:N1} MB:' -f $todo.Count, $mb)
    foreach ($t in $todo) {
        $how = if ($t.New) { 'new' } elseif ($t.Edited) { 'you edited it: the new one goes to .new' }
               elseif ($t.OldCopy) { 'changed: yours is kept as .old' } else { 'changed' }
        Write-Host ("  {0}  ({1})" -f $t.Rel, $how)
    }
}
if ($Check) { exit 0 }

# the settings templates as they were before this update (the player's inis were made from these or older ones)
$oldTpl = @{}
foreach ($k in $Templates.Keys) {
    $p = Join-Path $Root ($k -replace '/', '\')
    if (Test-Path -LiteralPath $p) { $oldTpl[$k] = [IO.File]::ReadAllLines($p, [Text.Encoding]::Default) }
}

$failed = 0
if ($todo.Count) {
    $wc = New-Object Net.WebClient
    $wc.Headers.Add('User-Agent', 'KFMod254-updater')
    $n = 0
    foreach ($t in $todo) {
        $n++
        Write-Progress -Activity 'Downloading' -Status $t.Rel -PercentComplete (100 * $n / $todo.Count)
        $dir = Split-Path -Parent $t.Path
        $tmp = $t.Path + '.download'
        try {
            if (-not (Test-Path -LiteralPath $dir)) { [void](New-Item -ItemType Directory -Path $dir) }
            $wc.DownloadFile("$Raw/$Repo/$($commit.sha)/" + (Get-Url ($Prefix + $t.Rel)), $tmp)
            if ((Get-BlobSha $tmp) -ne $t.Sha) { throw 'the download is damaged (hash mismatch)' }
            $dest = if ($t.Edited) { $t.Path + '.new' } else { $t.Path }
            if ($t.OldCopy) { Copy-Item -LiteralPath $t.Path -Destination ($t.Path + '.old') -Force }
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
            $why = $_.Exception.Message
            if ($why -match 'denied|unauthori') {
                $why += ' (close the game and the editor, or right-click Update KFMod254.bat > Run as administrator)'
            }
            Write-Host ("  FAILED {0}: {1}" -f $t.Rel, $why) -ForegroundColor Red
        }
    }
    Write-Progress -Activity 'Downloading' -Completed
}
Write-State $state

# the settings the build's templates need, carried into the player's own inis
foreach ($k in $Templates.Keys) {
    $tpl = Join-Path $Root ($k -replace '/', '\')
    $st = $state[$k]
    if (-not (Test-Path -LiteralPath $tpl) -or -not $st -or $st.Kept) { continue }   # (missing, or the player's own)
    $new = [IO.File]::ReadAllLines($tpl, [Text.Encoding]::Default)
    $player = Join-Path $Root $Templates[$k]
    try { $did = @(Merge-Ini $player $new $oldTpl[$k]) }
    catch { Write-Host "  Could not update $($Templates[$k]): $($_.Exception.Message)" -ForegroundColor Red; $failed++; continue }
    if ($did.Count) {
        Write-Host ("Settings: {0} line(s) brought up to date in {1} (the file before is {1}.old):" -f $did.Count,
            $Templates[$k])
        foreach ($d in $did) { Write-Host "  $d" }
    }
}

if ($failed) {
    Write-Host "$failed file(s) failed. Close the game and the editor (they lock the files), then run the update again." -ForegroundColor Red
    exit 1
}
if ($todo.Count) { Write-Host "Updated to: $title" -ForegroundColor Green; Write-Host "What's new is at the top of Readme.txt." }
else { Write-Host 'Up to date.' -ForegroundColor Green }
if ($Here -ne $Root.TrimEnd('\')) {
    Write-Host ''
    Write-Host "KFMod254 is in $Root" -ForegroundColor Green
    Write-Host "To play: Play KF.bat there. Next time, update with Update KFMod254.bat there (this copy can go)."
}
exit 0
