@echo off
setlocal

:: Usage: rebuild.bat [debug|release]
set "CFG=%~1"
if "%CFG%"=="" set "CFG=debug"

call "%~dp0clean.bat" %CFG% || exit /b 1
call "%~dp0build.bat" %CFG% || exit /b 1

endlocal
