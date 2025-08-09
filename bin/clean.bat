@echo off
setlocal

:: Usage: clean.bat [debug|release|all]
set "CFG=%~1"
if "%CFG%"=="" set "CFG=all"

set "ROOT=%~dp0.."

if /I "%CFG%"=="debug" (
  echo [INFO] Removing: %ROOT%\_build\debug
  rmdir /S /Q "%ROOT%\_build\debug" 2>nul
) else if /I "%CFG%"=="release" (
  echo [INFO] Removing: %ROOT%\_build\release
  rmdir /S /Q "%ROOT%\_build\release" 2>nul
) else (
  echo [INFO] Removing: %ROOT%\_build
  rmdir /S /Q "%ROOT%\_build" 2>nul
)

echo [SUCCESS] Clean completed.
endlocal
