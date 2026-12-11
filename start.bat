@echo off
chcp 65001 >nul
title Solar System Server
color 0A

echo.
echo ╔══════════════════════════════════════╗
echo ║   SOLAR SYSTEM - Starting Server    ║
echo ╚══════════════════════════════════════╝
echo.

:: Check if Python is available
python --version >nul 2>&1
if %errorlevel%==0 (
    echo [OK] Python found. Starting server...
    echo.
    echo Server running at: http://localhost:8000
    echo DON'T CLOSE THIS WINDOW!
    echo.
    start http://localhost:8000
    python -m http.server 8000
    goto :end
)

:: Fallback to Node.js
node --version >nul 2>&1
if %errorlevel%==0 (
    echo [OK] Node.js found. Starting server...
    echo.
    echo Server running at: http://localhost:3000
    echo DON'T CLOSE THIS WINDOW!
    echo.
    start http://localhost:3000
    npx serve -p 3000
    goto :end
)

echo [ERROR] Neither Python nor Node.js found!
echo Please install Python from python.org
pause
:end