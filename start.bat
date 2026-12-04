@echo off
rem Heartland 2027 app - double-click to run it on Windows.
rem Installs what the app needs the first time, starts it and opens it in your browser.
rem Leave this window open while you use the app; close it to stop.
setlocal
cd /d "%~dp0"

if "%PORT%"=="" set PORT=8443
set URL=http://localhost:%PORT%
set PNPM_VERSION=10.34.3

where node >nul 2>nul
if errorlevel 1 (
  echo Node.js isn't installed. Install the LTS version from https://nodejs.org, then double-click this file again.
  start "" https://nodejs.org
  pause
  exit /b 1
)

echo Installing what the app needs (the first run takes a minute)...
call npx --yes pnpm@%PNPM_VERSION% install
if errorlevel 1 (
  echo Install failed. See the messages above.
  pause
  exit /b 1
)

echo Starting Heartland at %URL%
rem open the browser after a few seconds, while the server starts
start "" /b cmd /c "timeout /t 6 /nobreak >nul & start "" %URL%"
call npx --yes pnpm@%PNPM_VERSION% run dev
pause
