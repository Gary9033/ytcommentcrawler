@echo off
setlocal

cd /d "%~dp0"

set "APP_FILE=youtube_toolbox.py"
set "APP_PORT=8502"
set "VENV_PYTHON=.venv\Scripts\python.exe"

echo Starting YouTube Toolbox...
echo Project folder: %CD%
echo.

if not exist "%VENV_PYTHON%" (
    echo Virtual environment .venv was not found.
    echo.
    echo Run these once in this folder:
    echo   py -3.11 -m venv .venv
    echo   %VENV_PYTHON% -m pip install -r requirements.txt
    echo.
    pause
    exit /b 1
)

"%VENV_PYTHON%" -c "import streamlit" >nul 2>nul
if errorlevel 1 (
    echo Streamlit is not installed in .venv. Run:
    echo   %VENV_PYTHON% -m pip install -r requirements.txt
    echo.
    pause
    exit /b 1
)

echo Using virtual environment: .venv

start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 3; Start-Process 'http://localhost:%APP_PORT%'"
"%VENV_PYTHON%" -m streamlit run "%APP_FILE%" --server.port %APP_PORT%

echo.
echo Streamlit stopped.
pause
exit /b 0
