@echo off
setlocal

:: Usage: build.bat [debug|release]
set "CFG=%~1"
if "%CFG%"=="" set "CFG=debug"

echo [INFO] Configure & Build with preset: %CFG%
cmake --preset %CFG% || exit /b 1
cmake --build --preset %CFG% || exit /b 1

echo [SUCCESS] Build completed: %CFG%
endlocal
