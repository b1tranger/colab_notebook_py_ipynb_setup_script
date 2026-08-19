#!/usr/bin/env bash
# Automated Environment Setup for Linux / macOS
set -e

# Resolve script directory and project root
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -d "$SCRIPT_DIR/../Dependencies" ]; then
    PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
elif [ -d "$SCRIPT_DIR/Dependencies" ]; then
    PROJECT_ROOT="$SCRIPT_DIR"
else
    PROJECT_ROOT="$(pwd)"
fi

echo "================================================================================"
echo "    APPLIED MACHINE LEARNING - AUTOMATED LOCAL ENVIRONMENT SETUP (UNIX/MACOS)"
echo "================================================================================"
echo "[INFO] Project root: $PROJECT_ROOT"

# Check for Python 3
if command -v python3 &>/dev/null; then
    PYTHON_BIN="python3"
elif command -v python &>/dev/null; then
    PYTHON_BIN="python"
else
    echo "[ERROR] Python is not installed. Please install Python 3.9+ via your package manager (apt, brew, etc.)."
    exit 1
fi

echo "[INFO] Using $($PYTHON_BIN --version)"

# Create virtual environment in project root
VENV_DIR="$PROJECT_ROOT/.venv"
if [ ! -d "$VENV_DIR" ]; then
    echo "[INFO] Creating virtual environment (.venv) at $VENV_DIR..."
    $PYTHON_BIN -m venv "$VENV_DIR"
else
    echo "[INFO] Virtual environment (.venv) already exists."
fi

# Activate virtual environment
echo "[INFO] Activating virtual environment..."
source "$VENV_DIR/bin/activate"

# Upgrade pip and install packaging tools
echo "[INFO] Upgrading pip, setuptools, wheel..."
pip install --upgrade pip setuptools wheel

REQ_PATH="$PROJECT_ROOT/Dependencies/requirements.txt"
if [ -f "$REQ_PATH" ]; then
    echo "[INFO] Installing dependencies locally from $REQ_PATH..."
    pip install -r "$REQ_PATH"
else
    echo "[ERROR] Could not find dependencies manifest at $REQ_PATH."
    exit 1
fi

# Register Jupyter Kernel
echo "[INFO] Registering Jupyter kernel 'applied-ml'..."
python -m ipykernel install --user --name=applied-ml --display-name "Python (Applied ML)"

echo "================================================================================"
echo "                         NOTEBOOK (.ipynb) USAGE GUIDE"
echo "================================================================================"
echo "1. In VS Code: Open any .ipynb file and select the 'Python (Applied ML)' kernel."
echo "2. In Browser: Run 'source .venv/bin/activate && jupyter notebook'."
echo "3. Colab datasets: Replace 'google.colab.files.upload()' with 'pd.read_csv(...)'. "
echo "4. Full technical guide and troubleshooting: See 'files/guide.md'."
echo "================================================================================"
