<#
.SYNOPSIS
    Automated Python environment setup and dependency installer for Applied Machine Learning & Jupyter Notebooks.
.DESCRIPTION
    Checks for Python, automatically installs Python via winget if missing, creates a virtual environment (.venv)
    in project root, upgrades packaging tools, installs localized dependencies from Dependencies folder,
    and registers the Jupyter ipykernel.
#>

[CmdletBinding()]
param(
    [switch]$ForceReinstall,
    [string]$PythonVersion = "3.11",
    [string]$ReqFile = ""
)

$ErrorActionPreference = "Stop"

# Determine project root (one level up from files/ if executed from files/, or current directory if root)
if (Test-Path (Join-Path $PSScriptRoot "..\Dependencies")) {
    $ProjectRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
} elseif (Test-Path (Join-Path $PSScriptRoot "Dependencies")) {
    $ProjectRoot = (Resolve-Path $PSScriptRoot).Path
} else {
    $ProjectRoot = (Get-Location).Path
}

function Write-Header {
    param([string]$Text)
    Write-Host "`n================================================================================" -ForegroundColor Cyan
    Write-Host " $Text" -ForegroundColor Cyan
    Write-Host "================================================================================" -ForegroundColor Cyan
}

function Write-Success {
    param([string]$Text)
    Write-Host "[SUCCESS] $Text" -ForegroundColor Green
}

function Write-Info {
    param([string]$Text)
    Write-Host "[INFO] $Text" -ForegroundColor Yellow
}

function Write-Err {
    param([string]$Text)
    Write-Host "[ERROR] $Text" -ForegroundColor Red
}

Write-Header "Applied Machine Learning - Python & Jupyter Environment Setup"
Write-Info "Project Root: $ProjectRoot"

# 1. Check for Python
Write-Info "Checking for Python installation..."
$pythonCmd = Get-Command python -ErrorAction SilentlyContinue

if (-not $pythonCmd) {
    Write-Info "Python was not found in PATH. Checking if winget is available for automated installation..."
    $wingetCmd = Get-Command winget -ErrorAction SilentlyContinue
    if ($wingetCmd) {
        Write-Info "Attempting automated installation of Python $PythonVersion via Windows Package Manager (winget)..."
        try {
            winget install Python.Python.3.11 --silent --accept-source-agreements --accept-package-agreements
            $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
            $pythonCmd = Get-Command python -ErrorAction SilentlyContinue
        } catch {
            Write-Err "Automated installation via winget encountered an issue."
        }
    }
    
    if (-not $pythonCmd) {
        Write-Err "Python is still not detected in PATH."
        Write-Host "Please install Python 3.9+ from https://www.python.org/downloads/ (ensure 'Add Python to PATH' is checked) or run 'files\install_python.ps1'." -ForegroundColor Yellow
        exit 1
    }
}

$pyVer = & python --version 2>&1
Write-Success "Detected $pyVer ($((Get-Command python).Source))"

# 2. Virtual Environment Setup in Project Root
$venvPath = Join-Path $ProjectRoot ".venv"

if ($ForceReinstall -and (Test-Path $venvPath)) {
    Write-Info "Removing existing virtual environment due to -ForceReinstall..."
    Remove-Item -Path $venvPath -Recurse -Force
}

if (-not (Test-Path $venvPath)) {
    Write-Info "Creating virtual environment at '$venvPath'..."
    python -m venv $venvPath
    Write-Success "Virtual environment (.venv) created."
} else {
    Write-Info "Virtual environment (.venv) already exists at '$venvPath'."
}

# 3. Activate Virtual Environment
$venvActivate = Join-Path $venvPath "Scripts\Activate.ps1"
if (Test-Path $venvActivate) {
    Write-Info "Activating virtual environment..."
    & $venvActivate
} else {
    Write-Err "Activation script not found at '$venvActivate'."
    exit 1
}

# 4. Upgrade pip and packaging tools
Write-Info "Upgrading pip, setuptools, and wheel..."
python -m pip install --upgrade pip setuptools wheel

# 5. Install Localized Dependencies from Dependencies/
if ($ReqFile -ne "") {
    $targetReq = $ReqFile
} else {
    $targetReq = Join-Path $ProjectRoot "Dependencies\requirements.txt"
}

if (-not (Test-Path $targetReq)) {
    Write-Err "Dependencies manifest not found at '$targetReq'."
    exit 1
}

Write-Info "Installing localized dependencies from '$targetReq'..."
pip install -r $targetReq

# 6. Register Jupyter Kernel
Write-Info "Registering Jupyter Kernel 'applied-ml'..."
python -m ipykernel install --user --name=applied-ml --display-name "Python (Applied ML)"

# 7. Verification Summary
Write-Header "Environment Verification"
$testScript = @"
import sys
import pandas as pd
import numpy as np
import sklearn
print(f'Python Version : {sys.version.split()[0]}')
print(f'Pandas Version : {pd.__version__}')
print(f'NumPy Version  : {np.__version__}')
print(f'Sklearn Version: {sklearn.__version__}')
"@

try {
    python -c "$testScript"
    Write-Success "Core packages successfully verified!"
} catch {
    Write-Info "Some optional libraries might need attention. See files/guide.md for troubleshooting."
}

# 8. Ample Guidance & Notebook Instructions
Write-Header "SETUP COMPLETE - HOW TO RUN YOUR NOTEBOOK (.ipynb) FILES"
Write-Host "--------------------------------------------------------------------------------" -ForegroundColor White
Write-Host "METHOD 1: In Visual Studio Code (Recommended)" -ForegroundColor Yellow
Write-Host "  1. Open this workspace or any Applied Machine Learning module folder in VS Code." -ForegroundColor White
Write-Host "  2. Open any '.ipynb' notebook file." -ForegroundColor White
Write-Host "  3. In the top-right corner of the editor, click on 'Select Kernel'." -ForegroundColor White
Write-Host "  4. Select 'Python Environments...' -> choose 'Python (Applied ML)' or '.venv'." -ForegroundColor White
Write-Host "  5. Run cells individually with 'Shift + Enter' or click 'Run All'." -ForegroundColor White
Write-Host ""
Write-Host "METHOD 2: In Web Browser (Jupyter Notebook / JupyterLab)" -ForegroundColor Yellow
Write-Host "  1. Double-click 'run_jupyter.bat' in the project root." -ForegroundColor White
Write-Host "  2. Your web browser will open at http://localhost:8888/." -ForegroundColor White
Write-Host "  3. Navigate to and open any '.ipynb' file." -ForegroundColor White
Write-Host "  4. In the top menu, ensure Kernel is set to 'Python (Applied ML)'." -ForegroundColor White
Write-Host ""
Write-Host "IMPORTANT: GOOGLE COLAB VS LOCAL NOTEBOOK EXECUTION" -ForegroundColor Magenta
Write-Host "  * If a notebook contains 'from google.colab import files; files.upload()':" -ForegroundColor White
Write-Host "    Replace it with 'pd.read_csv(\"filename.csv\")' or 'pd.read_excel(\"filename.xlsx\")'." -ForegroundColor White
Write-Host "  * Ensure the CSV/XLSX dataset is in the same directory as the notebook." -ForegroundColor White
Write-Host "  * For full Colab-to-Local conversion code and troubleshooting, see 'files/guide.md'." -ForegroundColor Cyan
Write-Host "--------------------------------------------------------------------------------" -ForegroundColor White
Write-Host "================================================================================`n" -ForegroundColor Cyan
