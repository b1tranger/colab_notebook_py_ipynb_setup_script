# 🚀 Colab Notebook Python & Jupyter Environment Setup Suite

[![Python](https://img.shields.io/badge/Python-3.9%20%7C%203.10%20%7C%203.11-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![Jupyter](https://img.shields.io/badge/Jupyter-Notebook%20%26%20Lab-F37626?logo=jupyter&logoColor=white)](https://jupyter.org/)
[![VS Code](https://img.shields.io/badge/IDE-VS%20Code-007ACC?logo=visualstudiocode&logoColor=white)](https://code.visualstudio.com/)
[![OS](https://img.shields.io/badge/OS-Windows%20%7C%20Linux%20%7C%20macOS-4EAA25)](https://github.com/)

A turnkey, automated environment provisioning and dependency management toolkit designed to run Google Colab Jupyter Notebooks (`.ipynb`) and Python machine learning projects locally with zero manual configuration.

---

## 📂 Clean Project Structure

```
colab_notebook_py_ipynb_setup_script/
├── .venv/                         # Isolated local virtual environment (auto-created)
├── Dependencies/                  # Localized dependency manifests
│   ├── README.md                  # Detailed package specs & offline wheel guide
│   ├── requirements.txt           # Master consolidated requirements manifest
│   ├── requirements-core.txt      # Core data stack (pandas, numpy, jupyter)
│   ├── requirements-ml.txt        # Classic ML, NLP & Feature Engineering
│   └── requirements-dl.txt        # Deep Learning (TensorFlow, Optuna, Kaggle API)
├── files/                         # Technical guides, scripts & manifests
│   ├── guide.md                   # Complete master guide, Colab migration & debug history
│   ├── setup_env.ps1              # Robust PowerShell automation script
│   ├── setup_env.sh               # Unix / Linux / macOS automated environment provisioner
│   ├── install_python.ps1         # Standalone automated Python 3.11 installer (Windows)
│   └── requirements.txt           # Reference to Dependencies/requirements.txt
├── prompts/                       # Prompt archives and development history
│   └── 1.user_ai_interaction.md   # Archived User-AI interaction and task logs
├── run_jupyter.bat                # One-click Jupyter Notebook launcher (Windows)
├── setup_env.bat                  # One-click automated environment setup script (Windows)
└── README.md                      # Primary repository README & run guide
```

---

## ⚡ Quick Start / Run Guide

### 🪟 Windows (Automated 1-Click Setup)

Simply double-click [`setup_env.bat`](file:///c:/Users/gsmur/OneDrive/Documents/GitHub/colab_notebook_py_ipynb_setup_script/setup_env.bat) or run from Command Prompt:

```cmd
setup_env.bat
```

> [!NOTE]
> The batch script handles everything automatically:
> 1. Checks if Python is installed; if missing, automatically installs Python 3.11 via `winget` and configures `PATH`.
> 2. Creates the `.venv` virtual environment in the project root.
> 3. Installs all packages locally from the [`Dependencies/`](file:///c:/Users/gsmur/OneDrive/Documents/GitHub/colab_notebook_py_ipynb_setup_script/Dependencies/) folder.
> 4. Registers the Jupyter kernel `Python (Applied ML)`.
> 5. Displays clear, step-by-step instructions on running `.ipynb` notebook files.

---

### 🐧 Linux / macOS Setup

Run the setup script inside `files/`:
```bash
chmod +x files/setup_env.sh
./files/setup_env.sh
```

---

### 🚀 Launching & Running Notebook Files

#### In Visual Studio Code (Recommended):
1. Open this workspace or any Applied Machine Learning module folder in VS Code.
2. Open any `.ipynb` notebook file.
3. Click **Select Kernel** in the top-right corner of the editor.
4. Choose **Python Environments...** → **Python (Applied ML)** or point to `.venv/Scripts/python.exe`.
5. Run cells sequentially using `Shift + Enter` or click **Run All**.

#### In Web Browser (JupyterLab / Notebook):
Double-click [`run_jupyter.bat`](file:///c:/Users/gsmur/OneDrive/Documents/GitHub/colab_notebook_py_ipynb_setup_script/run_jupyter.bat) in the project root or run:
```bash
# Windows
.\.venv\Scripts\activate
jupyter notebook

# Linux/macOS
source .venv/bin/activate
jupyter notebook
```

---

## 📖 Full Guide & Debug History

For in-depth explanations, step-by-step conversion of Google Colab upload routines (`google.colab.files.upload()`) to local filesystem paths, curriculum mapping for Applied Machine Learning modules (01 to 11), and solutions to common errors (PowerShell execution policies, kernel registration, C++ build tools, CUDA GPU setup, Kaggle API setup):

👉 **Please check [`files/guide.md`](file:///c:/Users/gsmur/OneDrive/Documents/GitHub/colab_notebook_py_ipynb_setup_script/files/guide.md)**

---

## 📦 Dependencies

All package dependencies are localized inside [`Dependencies/`](file:///c:/Users/gsmur/OneDrive/Documents/GitHub/colab_notebook_py_ipynb_setup_script/Dependencies/). Refer to [`Dependencies/README.md`](file:///c:/Users/gsmur/OneDrive/Documents/GitHub/colab_notebook_py_ipynb_setup_script/Dependencies/README.md) for modular requirement files (Core, Classic ML, Deep Learning) and offline wheel caching instructions.

---

## 💬 Prompts & AI History

All user-agent interactions, design decisions, and logs are archived under [`prompts/1.user_ai_interaction.md`](file:///c:/Users/gsmur/OneDrive/Documents/GitHub/colab_notebook_py_ipynb_setup_script/prompts/1.user_ai_interaction.md).
