# Localized Dependencies Specification

This folder houses the dependency specifications for running the entire Applied Machine Learning curriculum and standalone Jupyter Notebooks locally or in cloud containers.

## 📦 Dependency Breakdown

| Category | Requirements File | Included Packages | Target Notebooks |
|---|---|---|---|
| **Master All-In-One** | [`requirements.txt`](file:///c:/Users/gsmur/OneDrive/Documents/GitHub/colab_notebook_py_ipynb_setup_script/Dependencies/requirements.txt) | All listed packages below | Notebooks 01 – 11 |
| **Core & EDA** | [`requirements-core.txt`](file:///c:/Users/gsmur/OneDrive/Documents/GitHub/colab_notebook_py_ipynb_setup_script/Dependencies/requirements-core.txt) | `pandas`, `numpy`, `matplotlib`, `seaborn`, `ipykernel`, `jupyter`, `notebook`, `openpyxl` | 01-Data Exploration, 02-Data Visualization |
| **Classic ML & NLP** | [`requirements-ml.txt`](file:///c:/Users/gsmur/OneDrive/Documents/GitHub/colab_notebook_py_ipynb_setup_script/Dependencies/requirements-ml.txt) | `scikit-learn`, `scikit-learn-extra`, `xgboost`, `imbalanced-learn`, `hdbscan`, `opencv-python-headless`, `nltk` | 03-Classification, 04-Feature Extraction, 05-Regression, 06-Feature Engineering, 07-Image ML, 10-Clustering |
| **Deep Learning & Tuning** | [`requirements-dl.txt`](file:///c:/Users/gsmur/OneDrive/Documents/GitHub/colab_notebook_py_ipynb_setup_script/Dependencies/requirements-dl.txt) | `tensorflow`, `optuna`, `kaggle` | 08-Neural Networks, 09-CNN, 11-Hyperparameter Tuning & ResNet50 |

---

## 🛠️ Offline Dependency Caching (Air-Gapped Setup)

If you need to install these packages in an environment without internet access:

1. **Download wheels locally on a connected machine:**
   ```bash
   pip download -r Dependencies/requirements.txt -d Dependencies/wheels
   ```

2. **Install from local wheel cache:**
   ```bash
   pip install --no-index --find-links=Dependencies/wheels -r Dependencies/requirements.txt
   ```

---

## ⚡ Platform-Specific Notes

- **NumPy & Pandas**: Constrained to NumPy `< 2.0.0` for full binary compatibility with compiled C-extensions in TensorFlow and HDBSCAN.
- **OpenCV**: Uses `opencv-python-headless` to eliminate unnecessary X11/Qt/GUI window dependencies in headless and notebook environments.
- **TensorFlow**: Standard CPU/GPU binary for modern x86_64 systems. For NVIDIA GPU acceleration on Windows, ensure CUDA Toolkit 12.x and cuDNN are installed or run within WSL2.
