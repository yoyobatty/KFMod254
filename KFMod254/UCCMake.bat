@echo off
rem Rebuilds the mod's own packages, in the order KFMod254.ini lists them: GoodKarma first (KFMod builds on it),
rem then KFMod and the packages built on it. ucc make only compiles a package whose .u is missing, so the old ones
rem are moved aside first, and put back if the build does not make them.
setlocal
set PKGS=GoodKarma KFMod KFChar KFGui KFMonsterVS KFTorch KFCampaign
set SYS=..\KFMod254\System
set OLD=..\KFMod254\System\BuildBackup
if not exist "%OLD%" mkdir "%OLD%"
for %%P in (%PKGS%) do (
	if exist "%SYS%\%%P.u" move /Y "%SYS%\%%P.u" "%OLD%\%%P.u" >nul
	if exist "%SYS%\%%P.ucl" move /Y "%SYS%\%%P.ucl" "%OLD%\%%P.ucl" >nul
)

..\system\ucc.exe make -mod="KFMod254"

for %%P in (%PKGS%) do (
	if not exist "%SYS%\%%P.u" (
		echo %%P.u was not made: the old one is put back.
		if exist "%OLD%\%%P.u" copy /Y "%OLD%\%%P.u" "%SYS%\%%P.u" >nul
		if exist "%OLD%\%%P.ucl" copy /Y "%OLD%\%%P.ucl" "%SYS%\%%P.ucl" >nul
	)
)
pause
..\system\ucc.exe dumpint -mod="KFMod254" ..\KFMod254\system\KFMod.u
..\system\ucc.exe exportcache -v -mod="KFMod254" ..\KFMod254\system\KFMod.u
rem (dumpint writes KFMod.int into the mod's System itself; exportcache leaves KFMod.ucl in the game's)
if exist ..\system\KFMod.int move /Y ..\system\KFMod.int ..\KFMod254\system\
if exist ..\system\KFMod.ucl move /Y ..\system\KFMod.ucl ..\KFMod254\system\
pause
