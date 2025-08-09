@echo off
setlocal

:: Usage: run.bat [debug|release]
set "CFG=%~1"
if "%CFG%"=="" set "CFG=debug"

if /I "%CFG%"=="debug" (
  set "CFG_UC=Debug"
) else if /I "%CFG%"=="release" (
  set "CFG_UC=Release"
) else (
  echo Usage: run.bat [debug^|release]
  exit /b 1
)

set "ROOT=%~dp0.."
set "EXE=%ROOT%\_build\%CFG%\%CFG_UC%\cppgame.exe"

if not exist "%EXE%" (
  echo [INFO] Executable not found. Building %CFG% first...
  call "%~dp0build.bat" %CFG% || exit /b 1
)

if not exist "%EXE%" (
  echo [ERROR] Executable not found: %EXE%
  exit /b 1
)

echo [INFO] Running: %EXE%
"%EXE%"
endlocal
