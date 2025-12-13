@echo off
echo ========================================
echo Restarting Datamantri Backend
echo ========================================
echo.

echo [1/3] Stopping all Python processes...
taskkill /F /IM python.exe /T >nul 2>&1
timeout /t 2 >nul

echo [2/3] Verifying port 5001 is free...
netstat -ano | findstr ":5001" >nul
if %errorlevel%==0 (
    echo WARNING: Port 5001 still in use, forcing cleanup...
    for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":5001"') do taskkill /PID %%a /F >nul 2>&1
    timeout /t 2 >nul
)

echo [3/3] Starting backend server...
cd /d "%~dp0backend"
call venv\Scripts\activate.bat
python app_simple.py

pause

