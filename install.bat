@echo off
setlocal enabledelayedexpansion
title MultiTool DC - Windows CMD Setup

echo.
echo ==================================================
echo           MULTITOOL DC - WINDOWS SETUP            
echo ==================================================
echo [*] Checking environment and setting up MultiTool...

set "TARGET_DIR=%USERPROFILE%\Desktop\multitool"
if not exist "%USERPROFILE%\Desktop" (
    set "TARGET_DIR=%USERPROFILE%\multitool"
)

if not exist "%TARGET_DIR%\input" (
    mkdir "%TARGET_DIR%\input" >nul 2>&1
)

set "BASE_URL=https://raw.githubusercontent.com/madannxd-jpg/multitool-pc/main"
set "EXE_PATH=%TARGET_DIR%\multitool.exe"

echo [*] Downloading multitool.exe...
where curl >nul 2>&1
if %errorlevel% equ 0 (
    curl -sL "%BASE_URL%/multitool.exe" -o "%EXE_PATH%"
) else (
    powershell -nop -c "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; (New-Object System.Net.WebClient).DownloadFile('%BASE_URL%/multitool.exe', '%EXE_PATH%')"
)

powershell -nop -c "Unblock-File '%EXE_PATH%'" >nul 2>&1

:: Create input templates
if not exist "%TARGET_DIR%\input\tokens.txt" type nul > "%TARGET_DIR%\input\tokens.txt"
if not exist "%TARGET_DIR%\input\proxies.txt" type nul > "%TARGET_DIR%\input\proxies.txt"
if not exist "%TARGET_DIR%\input\boosttoken.txt" type nul > "%TARGET_DIR%\input\boosttoken.txt"
if not exist "%TARGET_DIR%\input\config.json" echo {"keylol": ""} > "%TARGET_DIR%\input\config.json"

:: Create run.bat helper
(
    echo @echo off
    echo title MultiTool DC
    echo cd /d "%%~dp0"
    echo start multitool.exe
    echo exit
) > "%TARGET_DIR%\run.bat"

:: Add global launcher in WindowsApps
if exist "%LOCALAPPDATA%\Microsoft\WindowsApps" (
    (
        echo @echo off
        echo cd /d "%TARGET_DIR%"
        echo start multitool.exe
    ) > "%LOCALAPPDATA%\Microsoft\WindowsApps\multitool.cmd"
)

echo.
echo ==================================================
echo            INSTALLATION COMPLETED! 🎉             
echo ==================================================
echo  Location: %TARGET_DIR%
echo.
echo  👉 1. Add your tokens (Max 10 per run safe limit):
echo     %TARGET_DIR%\input\tokens.txt
echo.
echo  👉 2. Launch MultiTool anytime by typing:
echo     multitool
echo     (or double click run.bat on your Desktop)
echo ==================================================
echo.

cd /d "%TARGET_DIR%"
start "" "%EXE_PATH%"
exit
