# Comprehensive Setup, Execution & Debugging Guide

Welcome to the **Applied Machine Learning & Jupyter Notebook Automation Suite** guide. This document provides an exhaustive reference for setting up Python environments, automating dependency management, running Google Colab `.ipynb` notebooks locally, and troubleshooting common issues.

---

## Table of Contents

1. [System Architecture & Clean Directory Layout](#1-system-architecture--clean-directory-layout)
2. [Automated Installation & Local Environment Setup](#2-automated-installation--local-environment-setup)
3. [Colab to Local Execution Transition Guide](#3-colab-to-local-execution-transition-guide)
4. [Applied Machine Learning Modules Index (01–11)](#4-applied-machine-learning-modules-index-0111)
5. [Jupyter & IDE Integration (VS Code & Web)](#5-jupyter--ide-integration-vs-code--web)
6. [Exhaustive Debugging History & Troubleshooting Playbook](#6-exhaustive-debugging-history--troubleshooting-playbook)
7. [Advanced Configuration (Kaggle API, GPU & Offline Wheels)](#7-advanced-configuration-kaggle-api-gpu--offline-wheels)

---

## 1. System Architecture & Clean Directory Layout

The workspace root is kept clean with only primary batch launchers and `README.md`. All secondary scripts, installers, and manifests reside in `files/`, while dependency manifests are localized in `Dependencies/`:

```
colab_notebook_py_ipynb_setup_script/
├── .venv/                         # Isolated Python virtual environment (auto-created on run)
├── Dependencies/                  # Localized modular dependencies
│   ├── README.md                  # Package breakdown & offline wheel caching instructions
│   ├── requirements.txt           # Master consolidated dependency manifest
│   ├── requirements-core.txt      # Core data stack (pandas, numpy, jupyter)
│   ├── requirements-ml.txt        # Classic ML, NLP, Feature Engineering
│   └── requirements-dl.txt        # Deep Learning (TensorFlow, Optuna, Kaggle API)
├── files/                         # Technical guides, supplementary scripts & manifests
│   ├── guide.md                   # Full master technical & debugging guide (This file)
│   ├── setup_env.ps1              # Robust PowerShell automated environment provisioner
│   ├── setup_env.sh               # Unix / Linux / macOS automated environment provisioner
│   ├── install_python.ps1         # Standalone automated Python 3.11 installer script
│   └── requirements.txt           # Pointer to Dependencies/requirements.txt
├── prompts/                       # Prompt archives & AI session history
│   └── 1.user_ai_interaction.md   # Archived User-AI interaction and task logs
├── run_jupyter.bat                # One-click Jupyter Notebook launcher (Windows)
├── setup_env.bat                  # One-click automated environment setup script (Windows)
└── README.md                      # Primary project overview, structure & run guide
```

---

## 2. Automated Installation & Local Environment Setup

### ⚡ Windows Automated Setup (Recommended)

1. **Option A (Batch Launcher - 1-Click)**:
   - Double-click [`setup_env.bat`](file:///c:/Users/gsmur/OneDrive/Documents/GitHub/colab_notebook_py_ipynb_setup_script/setup_env.bat) or run from CMD:
     ```cmd
     setup_env.bat
     ```
   - The script will automatically:
     - Detect if Python is installed; if missing, install Python 3.11 silently using `winget` and configure `PATH`.
     - Create a local virtual environment (`.venv`).
     - Install all packages locally from [`Dependencies/requirements.txt`](file:///c:/Users/gsmur/OneDrive/Documents/GitHub/colab_notebook_py_ipynb_setup_script/Dependencies/requirements.txt).
     - Register the Jupyter ipykernel `Python (Applied ML)`.
     - Display complete step-by-step instructions on running `.ipynb` notebook files.

2. **Option B (PowerShell Direct Execution)**:
   - Run from PowerShell:
     ```powershell
     powershell -ExecutionPolicy Bypass -File .\files\setup_env.ps1
     ```

### 🐧 Linux / macOS Automated Setup

1. Run the shell script inside `files/`:
   ```bash
   chmod +x files/setup_env.sh
   ./files/setup_env.sh
   ```

---

## 3. Colab to Local Execution Transition Guide

Google Colab notebooks typically use interactive upload prompts like:

```python
# ❌ Google Colab Specific Pattern
from google.colab import files
uploaded = files.upload()
```

When executing locally in VS Code or Jupyter, `google.colab` is not available.

### ✅ Recommended Dual-Compatibility Pattern

Replace Colab-only file upload cells with this universal snippet that runs **both locally and on Google Colab without changes**:

```python
import os
import pandas as pd

# Check if running in Google Colab
try:
    import google.colab
    IN_COLAB = True
except ImportError:
    IN_COLAB = False

dataset_filename = 'titanic.csv'

if IN_COLAB:
    from google.colab import files
    if not os.path.exists(dataset_filename):
        print(f"Please upload {dataset_filename}:")
        uploaded = files.upload()
    df = pd.read_csv(dataset_filename)
else:
    # Running locally: search current notebook directory or parent folders
    possible_paths = [
        dataset_filename,
        os.path.join(os.path.dirname(__file__) if '__file__' in locals() else '.', dataset_filename),
        os.path.join('..', dataset_filename),
        os.path.join('.', dataset_filename)
    ]
    filepath = next((p for p in possible_paths if os.path.exists(p)), dataset_filename)
    print(f"Loading local dataset from: {filepath}")
    df = pd.read_csv(filepath)
```

---

## 4. Applied Machine Learning Modules Index (01–11)

Based on the [Applied-Machine-Learning](file:///c:/Users/gsmur/OneDrive/Documents/GitHub/Applied-Machine-Learning) curriculum:

| # | Module | Dataset | Key Techniques & Algorithms |
|---|---|---|---|
| **01** | `01-data-exploration` | `titanic.csv` | Pandas indexing, data cleaning, summary statistics, missing values. |
| **02** | `02-data-visualization` | *(Derived/Built-in)* | Matplotlib & Seaborn plots (scatter, boxplots, histograms, correlation heatmaps). |
| **03** | `03-classification-basics` | `zoo.csv` | Decision Trees, Logistic Regression, train/test splitting, confusion matrices. |
| **04** | `04-classification-feature-extraction` | `bbc_dataset.xlsx` | NLP text classification, Bag-of-Words (CountVectorizer), TF-IDF, NLTK stopword removal. |
| **05** | `05-regression` | `garments_worker_productivity.csv` | Linear Regression, Decision Tree Regressor, Random Forest, SVR, R² & RMSE metrics. |
| **06** | `06-feature-engineering` | `cirrhosis.csv` | One-Hot / Target encoding, KNN/Iterative Imputation, StandardScaler, SMOTE, GridSearchCV. |
| **07** | `07-image-classification-conventional-ml` | *(Image dataset)* | Handcrafted image features (color histograms, edge detection), classic classifiers (SVM, RF). |
| **08** | `08-neural-networks` | `diabetes.csv` | Feedforward Artificial Neural Networks (ANN), Keras Sequential API, Dropout, EarlyStopping. |
| **09** | `09-image-classification-cnn` | *Chess Pieces (Kaggle)* | Convolutional Neural Networks (CNN), Max-Pooling, Data Augmentation, VGG16 Transfer Learning. |
| **10** | `10-clustering` | `countries_of_the_world.csv` | Unsupervised learning, K-Means, DBSCAN, HDBSCAN, Silhouette scores. |
| **11** | `11-hyperparameter-tuning-transfer-learning` | *Chess Pieces (Kaggle)* | ResNet50 deep feature extraction, Optuna Bayesian hyperparameter optimization. |

---

## 5. Jupyter & IDE Integration (VS Code & Web)

### 🔹 Using VS Code
1. Install the **Python** (`ms-python.python`) and **Jupyter** (`ms-toolsai.jupyter`) extensions.
2. Open any `.ipynb` notebook file.
3. Click the kernel selector in the top-right corner of the editor.
4. Select **Python Environments...** → **Python (Applied ML)** or point to `.venv/Scripts/python.exe`.

### 🔹 Using JupyterLab / Classic Notebook
1. Launch Jupyter using [`run_jupyter.bat`](file:///c:/Users/gsmur/OneDrive/Documents/GitHub/colab_notebook_py_ipynb_setup_script/run_jupyter.bat) or run:
   ```bash
   jupyter notebook
   ```
2. In the notebook menu, select **Kernel** → **Change Kernel** → **Python (Applied ML)**.

---

## 6. Exhaustive Debugging History & Troubleshooting Playbook

### 🔴 Problem 1: PowerShell Execution Policy Error
**Symptom:** `File ... cannot be loaded because running scripts is disabled on this system.`  
**Solution:** Run [`setup_env.bat`](file:///c:/Users/gsmur/OneDrive/Documents/GitHub/colab_notebook_py_ipynb_setup_script/setup_env.bat) which includes `-ExecutionPolicy Bypass`, or execute:
```powershell
powershell -ExecutionPolicy Bypass -File .\files\setup_env.ps1
```

---

### 🔴 Problem 2: `ModuleNotFoundError: No module named 'google'`
**Symptom:** `ModuleNotFoundError: No module named 'google.colab'`  
**Solution:** Replace `from google.colab import files; files.upload()` with standard pandas reading (`pd.read_csv('filename.csv')`). Refer to [Section 3](#3-colab-to-local-execution-transition-guide).

---

### 🔴 Problem 3: Jupyter Kernel Not Appearing in VS Code
**Symptom:** VS Code kernel selector does not list `Python (Applied ML)`.  
**Solution:** Register the kernel manually inside `.venv`:
```powershell
.\.venv\Scripts\Activate.ps1
python -m ipykernel install --user --name=applied-ml --display-name "Python (Applied ML)"
```
In VS Code, open the Command Palette (`Ctrl+Shift+P`), run `Developer: Reload Window`.

---

### 🔴 Problem 4: HDBSCAN / C++ Build Tools Compilation Error
**Symptom:** `error: Microsoft Visual C++ 14.0 or greater is required.`  
**Solution:** Install pre-compiled binary wheels:
```powershell
pip install --only-binary :all: hdbscan
```

---

### 🔴 Problem 5: OpenCV GUI / DLL Load Failed
**Symptom:** `ImportError: DLL load failed while importing cv2`  
**Solution:** Use `opencv-python-headless` (included in `Dependencies/requirements.txt`).

---

### 🔴 Problem 6: TensorFlow GPU & CUDA Compatibility on Windows
**Symptom:** `TensorFlow: Could not find CUDA drivers / defaulting to CPU.`  
**Solution:** TensorFlow automatically uses CPU mode. For NVIDIA GPU acceleration on Windows, run inside WSL2 (Ubuntu 22.04) with NVIDIA CUDA 12.x.

---

### 🔴 Problem 7: Kaggle API 401 Unauthorized Error (Notebooks 09 & 11)
**Symptom:** `kaggle.rest.ApiException: (401) Unauthorized`  
**Solution:** Place your `kaggle.json` token in `C:\Users\<Username>\.kaggle\kaggle.json` (Windows) or `~/.kaggle/kaggle.json` (Linux/macOS).

---

## 7. Advanced Configuration (Kaggle API, GPU & Offline Wheels)

### 📦 Pre-caching Dependencies for Offline Installation
```bash
# Download wheels on an internet-connected machine:
pip download -r Dependencies/requirements.txt -d Dependencies/wheels

# Install offline:
pip install --no-index --find-links=Dependencies/wheels -r Dependencies/requirements.txt
```
