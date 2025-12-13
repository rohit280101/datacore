@echo off
echo ========================================
echo Starting Datamantri Backend Server
echo ========================================
echo.

cd /d "%~dp0backend"
call venv\Scripts\activate.bat
python app_simple.py

pause

