@echo off
setlocal
set "NEGATIVE=Stay up longer!!"
set "POSITIVE=Get ready for bed!"

rem get current hour (safe extraction + trim)
call :getHour hour

rem trim any leading spaces and normalize to number
for /f "tokens=* delims= " %%G in ("%hour%") do set "hour=%%G"
set /a hour=1%hour%-100 >nul 2>&1

rem if 21 (9pm) or later -> stay up longer
if %hour% GEQ 21 (
    echo %NEGATIVE%
) else (
    echo %POSITIVE%
)

endlocal
pause
goto :eof

:getHour
rem %1 = variable name to set
for /f "tokens=1 delims=:" %%H in ("%time%") do set "%~1=%%H"
goto :eof


