@echo off
setlocal
title Launch Jupyter Notebook (Applied ML)

echo ================================================================================
echo               LAUNCHING JUPYTER NOTEBOOK (APPLIED MACHINE LEARNING)
echo ================================================================================
echo.

if not exist "%~dp0.venv\Scripts\activate.bat" (
    echo [ERROR] Virtual environment (.venv) was not found.
    echo Please run 'setup_env.bat' first to install Python dependencies!
    echo.
    pause
    exit /b 1
)

echo [INFO] Activating virtual environment (.venv)...
call "%~dp0.venv\Scripts\activate.bat"

echo [INFO] Starting Jupyter Notebook server...
echo [INFO] Your browser will open shortly at http://localhost:8888/
echo [INFO] Press Ctrl+C in this terminal window to stop the server when done.
echo.
echo NOTE: Make sure kernel is set to 'Python (Applied ML)' in your open notebooks.
echo ================================================================================
echo.

jupyter notebook
pause
