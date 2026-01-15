@echo off
chcp 65001 >nul
title Web Penetration Testing Tool
color 0A

echo.
echo ===============================================
echo    Web Penetration Testing Tool Launcher
echo ===============================================
echo.

python pentest_tool.py

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo Error occurred. Please check Python installation.
    pause
)
