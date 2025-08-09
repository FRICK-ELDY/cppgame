@echo off
setlocal enabledelayedexpansion

REM === Paths ===
set PROJECT_ROOT=%~dp0..
set VCPKG_ROOT=%PROJECT_ROOT%\tools\vcpkg
set VCPKG_INSTALLED=%PROJECT_ROOT%\vcpkg_installed

echo [INFO] Project root: %PROJECT_ROOT%
echo [INFO] vcpkg root  : %VCPKG_ROOT%

REM === vcpkg install ===
if not exist "%VCPKG_ROOT%\vcpkg.exe" (
    echo [INFO] Cloning vcpkg...
    git clone --depth 1 https://github.com/microsoft/vcpkg "%VCPKG_ROOT%"
    call "%VCPKG_ROOT%\bootstrap-vcpkg.bat" -disableMetrics
) else (
    echo [INFO] vcpkg already exists.
)

echo [INFO] Installing libraries (manifest mode)...
"%VCPKG_ROOT%\vcpkg.exe" install --triplet x64-windows --x-manifest-root "%PROJECT_ROOT%" --x-install-root "%VCPKG_INSTALLED%"

echo [SUCCESS] Setup completed.
echo         Local deps: %VCPKG_INSTALLED%
pause
