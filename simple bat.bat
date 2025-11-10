
@echo off
setlocal
set "NEGATIVE=Stay up longer!!"
set "POSITIVE=Get ready for bed!"

rem get current hour (safe extraction + trim)
call :getHour hour

rem Make a decision based on numeric hour
if %hour% LSS 23 (
    echo %NEGATIVE%
) else (
    echo %POSITIVE%
)

endlocal
pause
goto :eof

:getHour
rem %1 = variable name to set
for /f "tokens=1 delims=:" %%H in ("%time%") do set "_hour=%%H"
for /f "tokens=* delims= " %%G in ("%%_hour%%") do set "%~1=%%G"
goto :eof

:afterHour

rem Make a decision based on current hour
if %hour% LSS 23
(
    echo %POSITIVE%
) else
 
(
        echo %NEGATIVE%
)


pause

