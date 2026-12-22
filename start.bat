@echo off
setlocal
title Cutie - Local Companion Launcher
cd /d "%~dp0"

set "PORT=%~1"
if "%PORT%"=="" set "PORT=8090"

set "VENDOR_DIR=vendor\three"
set "THREE_URL=https://cdn.jsdelivr.net/npm/three@0.169.0/build/three.module.js"
set "ORBIT_URL=https://cdn.jsdelivr.net/npm/three@0.169.0/examples/jsm/controls/OrbitControls.js"

echo ========================================================
echo   Cutie - Safe Local Launcher (localhost only: 127.0.0.1)
echo ========================================================
echo.

REM 1. Download pinned Three.js 0.169.0 files ONLY if missing
if not exist "%VENDOR_DIR%\three.module.js" (
  echo Downloading Three.js 0.169.0 from jsDelivr ^(HTTPS^)...
  if not exist "%VENDOR_DIR%" mkdir "%VENDOR_DIR%"
  powershell -NoProfile -ExecutionPolicy Bypass -Command "try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%THREE_URL%' -OutFile '%VENDOR_DIR%\three.module.js' -UseBasicParsing; exit 0 } catch { exit 1 }"
  if errorlevel 1 (
    echo [ERROR] Could not download three.module.js. Check your internet connection.
    pause
    exit /b 1
  )
)

if not exist "%VENDOR_DIR%\OrbitControls.js" (
  echo Downloading OrbitControls.js 0.169.0 from jsDelivr ^(HTTPS^)...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%ORBIT_URL%' -OutFile '%VENDOR_DIR%\OrbitControls.js' -UseBasicParsing; exit 0 } catch { exit 1 }"
  if errorlevel 1 (
    echo [ERROR] Could not download OrbitControls.js. Check your internet connection.
    pause
    exit /b 1
  )
)

REM 2. Find Python 3 (never auto-installs executables)
set "PY_CMD="
where python >nul 2>nul && set "PY_CMD=python"
if "%PY_CMD%"=="" (
  where py >nul 2>nul && set "PY_CMD=py -3"
)

if "%PY_CMD%"=="" (
  echo [ERROR] Python 3 was not found on your PATH.
  echo Please install Python 3 from https://www.python.org/downloads/
  echo ^(Remember to check "Add Python to PATH" during installation.^)
  pause
  exit /b 1
)

echo Starting safe localhost server at http://127.0.0.1:%PORT%/cutie.html
echo Close this window anytime to stop the server.
echo.
start "" "http://127.0.0.1:%PORT%/cutie.html"
%PY_CMD% -m http.server %PORT% --bind 127.0.0.1
pause
