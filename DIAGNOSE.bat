@echo off
chcp 65001 >nul
cd /d "%~dp0"
title AMRTF-Desk Startup Diagnostics
echo ========================================================
echo  AMRTF-Desk Startup Diagnostic Runner
echo ========================================================
echo.

if exist "%~dp0bin\node.exe" (
    echo [OK] Running diagnostics with bundled node.exe...
    "%~dp0bin\node.exe" "%~dp0scripts\diagnose-runner.mjs"
) else (
    echo [WARN] bin\node.exe not found, trying system Node.js...
    node "%~dp0scripts\diagnose-runner.mjs"
)

echo.
echo ========================================================
echo  Done. See the messages above or logs\diagnose.log
echo ========================================================
pause
