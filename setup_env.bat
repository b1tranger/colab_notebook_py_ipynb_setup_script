@echo off
setlocal enabledelayedexpansion
title Applied Machine Learning & Jupyter Notebook Setup

echo ================================================================================
echo        APPLIED MACHINE LEARNING - AUTOMATED LOCAL ENVIRONMENT SETUP
echo ================================================================================
echo.

:: 1. Check for Python in PATH
where python >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [WARNING] Python is not detected in your system PATH.
    echo Launching automated Python installation via PowerShell helper...
    echo.
    powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0files\setup_env.ps1"
    if %ERRORLEVEL% NEQ 0 (
        echo.
        echo [ERROR] Automated setup could not complete because Python is missing.
        echo Please download and install Python 3.9+ from https://www.python.org/downloads/
        echo Make sure to check the box "Add Python to PATH" during installation.
        echo.
        pause
        exit /b 1
    )
    goto instructions
)

:: If Python is present, run the automated setup process with PowerShell helper
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0files\setup_env.ps1"
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [WARNING] PowerShell setup encountered an issue. Falling back to direct CMD setup...
    
    :: Fallback: Direct CMD execution
    if not exist "%~dp0.venv" (
        echo Creating virtual environment in .venv...
        python -m venv "%~dp0.venv"
    )
    
    echo Activating virtual environment...
    call "%~dp0.venv\Scripts\activate.bat"
    
    echo Upgrading pip and build tools...
    python -m pip install --upgrade pip setuptools wheel
    
    echo Installing dependencies locally from Dependencies\requirements.txt...
    pip install -r "%~dp0Dependencies\requirements.txt"
    
    echo Registering Jupyter Kernel...
    python -m ipykernel install --user --name=applied-ml --display-name "Python (Applied ML)"
)

:instructions
echo.
echo ================================================================================
echo                         NOTEBOOK (.ipynb) USAGE GUIDE
echo ================================================================================
echo.
echo [1] RUNNING NOTEBOOKS IN VISUAL STUDIO CODE (RECOMMENDED):
echo     * Open VS Code in your project workspace.
echo     * Open any Jupyter notebook file (.ipynb).
echo     * Look at the top-right corner of the notebook editor and click "Select Kernel".
echo     * Choose "Python Environments..." and pick "Python (Applied ML)" or ".venv".
echo     * Run cells sequentially using Shift+Enter or click "Run All".
echo.
echo [2] RUNNING NOTEBOOKS IN WEB BROWSER (JUPYTERLAB / NOTEBOOK):
echo     * Double-click "run_jupyter.bat" in the project root folder.
echo     * A browser window will automatically launch at http://localhost:8888/.
echo     * Open any .ipynb file and verify Kernel is set to "Python (Applied ML)".
echo.
echo [3] GOOGLE COLAB VS LOCAL NOTEBOOK COMPATIBILITY:
echo     * Colab notebooks use "from google.colab import files; files.upload()".
echo     * When running locally, replace those lines with standard pandas calls:
echo           df = pd.read_csv("dataset_name.csv")
echo           # or: df = pd.read_excel("dataset_name.xlsx")
echo     * Ensure the dataset file is placed in the same folder as the notebook.
echo.
echo [4] DOCUMENTATION, ADVANCED CONFIGURATION & TROUBLESHOOTING:
echo     * For full module guides, Kaggle API setup, and debug history, open:
echo       files\guide.md
echo     * For modular dependencies breakdowns and offline wheel caching, open:
echo       Dependencies\README.md
echo.
echo ================================================================================
echo Setup finished successfully. Press any key to exit this window.
echo ================================================================================
pause
