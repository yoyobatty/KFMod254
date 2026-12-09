@ECHO OFF
SET MOD_NAME=KFMod254
COPY system\%MOD_NAME%.log System\%MOD_NAME%.old.log
START ..\system\ut2004.exe %1 %2 %3 %4 %5 %6 %7 %8 %9 -MOD=%MOD_NAME%