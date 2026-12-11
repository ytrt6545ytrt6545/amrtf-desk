@echo off
chcp 65001 >nul
cd /d "%~dp0"
title AMRTF-Desk Playout Core

if exist "%~dp0bin\node.exe" (
    set "NODE_BIN=%~dp0bin\node.exe"
) else (
    set "NODE_BIN=node"
)

:: Use Start-Process; VBScript is blocked on Windows 11
powershell -NoProfile -WindowStyle Hidden -Command "Start-Process -FilePath '%NODE_BIN%' -ArgumentList 'server.mjs' -WorkingDirectory '%~dp0' -WindowStyle Hidden"
exit /b 0
