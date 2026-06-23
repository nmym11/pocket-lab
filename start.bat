@echo off
cd /d "%~dp0"

if exist "node.exe" (
  echo Starting Pocket Lab...
  start "" "http://localhost:5173"
  node.exe serve.cjs
  pause
  exit /b
)

where node >nul 2>nul
if not errorlevel 1 (
  echo Starting Pocket Lab...
  start "" "http://localhost:5173"
  node serve.cjs
  pause
  exit /b
)

echo Node.js not found. Trying PowerShell server...
start "" "http://localhost:5173"
powershell -ExecutionPolicy Bypass -File "%~dp0server.ps1"
pause