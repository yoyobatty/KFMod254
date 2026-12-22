@ECHO OFF
CD /D "%~dp0"
SET MOD_NAME=KFMod254
IF EXIST System\%MOD_NAME%.log COPY /Y System\%MOD_NAME%.log System\%MOD_NAME%.old.log >NUL
REM With the UT2004 engine patch installed this starts the 64-bit game in SystemPatched.
IF EXIST "..\SystemPatched\UT2004.exe" IF EXIST "..\play-kfmod254.bat" (
CALL "..\play-kfmod254.bat" %*
EXIT /B
)
CD ..\System
START "" UT2004.exe %* -MOD=%MOD_NAME%
