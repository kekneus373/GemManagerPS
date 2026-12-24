@echo off
title Gem Manager Daemon
setlocal

set "SCRIPT_PATH=%~dp0"

:: Enable ANSI color escape sequences in cmd.exe
for /f "tokens=2 delims=: " %%a in ('%SystemRoot%\System32\chcp.com') do set "ORIGINAL_CP=%%a"
chcp 65001 >nul

:: Define ANSI color codes
set "ESC="
set "CYAN=%ESC%[96m"
set "GREEN=%ESC%[92m"
set "YELLOW=%ESC%[93m"
set "RED=%ESC%[91m"
set "RESET=%ESC%[0m"

cls
echo %CYAN%==========================================%RESET%
echo %GREEN%      Starting Gem Manager Daemon         %RESET%
echo %CYAN%==========================================%RESET%
echo.

cd /d "%SCRIPT_PATH%"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT_PATH%Start-GemManager.ps1" -Daemon
set "DAEMON_EXIT=%ERRORLEVEL%"

:: Request cleanup through a separate PowerShell process for Ctrl+C and terminated daemons.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT_PATH%Start-GemManager.ps1" -Stop >nul 2>&1

echo.
echo %YELLOW%------------------------------------------%RESET%
echo %RED%      Gem Manager Daemon Stopped (exit %DAEMON_EXIT%).         %RESET%
echo %YELLOW%------------------------------------------%RESET%
echo.

:: Restore original code page on exit
if defined ORIGINAL_CP chcp %ORIGINAL_CP% >nul
exit /b %DAEMON_EXIT%