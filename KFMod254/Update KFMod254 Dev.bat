@echo off
rem Update KFMod254 Dev.bat: gets the newest test build of KFMod254 from GitHub (yoyobatty/KFMod254). Just double-click it.
rem Test builds come out more often and can have bugs, and most servers don't run them. Update KFMod254.bat puts you back
rem on the normal build.
rem It works from your KFMod254 folder, from your UT2004 folder (KFMod254 gets made there) or from anywhere else
rem (Downloads, say): then it finds UT2004 by itself. Only the files that changed are downloaded.
rem   Update KFMod254 Dev.bat -Check     only say what would change
setlocal
set "KFPS1=%~dp0kfupdate.ps1"
if exist "%KFPS1%" goto run
rem no kfupdate.ps1 beside this file: fetch the newest one
set "KFPS1=%TEMP%\kfupdate.ps1"
echo Getting the updater...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $u=$env:KFUPDATE_PS1; if (-not $u) { $u='https://raw.githubusercontent.com/yoyobatty/KFMod254/main/KFMod254/kfupdate.ps1' }; (New-Object Net.WebClient).DownloadFile($u, $env:KFPS1)"
if errorlevel 1 goto nodl
:run
rem (one block: cmd reads all of it before it runs, so an update that replaces this file can't trip it)
(
powershell -NoProfile -ExecutionPolicy Bypass -File "%KFPS1%" -Start "%~dp0." -Branch dev %*
pause
exit /b
)
:nodl
echo Could not download the updater. Check your internet connection and try again.
pause
exit /b 1
