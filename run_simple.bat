@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo ===============================================
echo   Web Penetration Testing Tool - Simple
echo ===============================================
echo.

:: Get Target URL
set /p TARGET_URL="Enter Target URL (https://example.com): "

if "%TARGET_URL%"=="" (
    echo [ERROR] URL cannot be empty!
    pause
    exit /b 1
)

echo.
echo ===============================================
echo Select Scan Mode
echo ===============================================
echo.
echo 1. Full Security Scan (with detailed results)
echo 2. Full Security Scan (with detailed results + AI analysis)
echo 3. Headers + SSL + Tech
echo 4. Subdomains + Directories + Ports
echo 5. Quick Check (Headers only)
echo 6. Exit
echo.

set /p CHOICE="Enter choice (1-6): "

set SCAN_ARGS=--full
set ENABLE_AI=
if "%CHOICE%"=="1" set SCAN_ARGS=--full
if "%CHOICE%"=="2" set SCAN_ARGS=--full --ai
if "%CHOICE%"=="3" set SCAN_ARGS=--headers --ssl --tech
if "%CHOICE%"=="4" set SCAN_ARGS=--subdomains --dirs --ports
if "%CHOICE%"=="5" set SCAN_ARGS=--headers

if "%CHOICE%"=="6" (
    echo.
    echo Exiting...
    pause
    exit /b 0
)

echo.
echo ===============================================
echo Running Scan
echo ===============================================
echo.
echo Target: %TARGET_URL%
echo Scan Mode: !SCAN_ARGS!
echo AI Analysis: Enabled for option 2 only
echo.

python pentest_tool.py -u "%TARGET_URL%" !SCAN_ARGS!

echo.
echo ===============================================
echo Scan Complete!
echo ===============================================
echo.
pause