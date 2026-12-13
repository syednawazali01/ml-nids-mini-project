# Machine Learning-Based Network Intrusion Detection System (NIDS) — Mini Project

A B.E. CSE (AIML) Mini Project implementing a machine learning-based **Network Intrusion Detection System (NIDS)** trained on the **NSL-KDD** dataset, complete with an interactive **Streamlit** web application for traffic classification and live packet capture via **Scapy**.

## Repository Structure

```text
├── app.py                     # Streamlit web application (manual input, live simulation, Scapy capture, batch CSV)
├── train_model.py             # Trains SVM, MLP, and Random Forest on NSL-KDD and saves best model
├── test_models.py             # Smoke test for loading the serialized model
├── requirements.txt           # Python dependencies
├── Run_NIDS_Windows.bat       # Windows launcher script
├── .streamlit/config.toml     # Streamlit server settings
├── data/
│   ├── KDDTrain+.txt          # NSL-KDD training dataset
│   └── KDDTest+.txt           # NSL-KDD test dataset
├── models/                    # Pre-trained scikit-learn models, scaler, encoders, and feature names
└── docs/
    ├── NIDS-Mini-Project-Report.docx   # Mini project report
    ├── Presentation_Guide.md           # Architecture & viva/presentation guide
    └── Code_Presentation_Slides.md     # Code walkthrough slides
```

## Key Features

- **Multi-Model Training & Selection:** Trains **Random Forest**, **MLP Neural Network**, and **LinearSVC (Calibrated SVM)** on the 41 NSL-KDD network flow features and selects the highest-accuracy classifier (`Random Forest`).
- **Interactive Streamlit Web App (`app.py`):**
  - **Manual Detection:** Test custom connection/flow feature values.
  - **Live Simulation:** Stream simulated network traffic packets.
  - **Live Capture:** Real-time packet sniffing on local interfaces via Scapy (requires Npcap on Windows / elevated privileges).
  - **Batch Analysis:** Upload CSV files for bulk inference and export results.

## Getting Started

```bash
python -m venv .venv
# Windows PowerShell:
.\.venv\Scripts\Activate.ps1
# Install dependencies:
pip install -r requirements.txt
# Run the web app:
python -m streamlit run app.py
```

To retrain the models from scratch:

```bash
python train_model.py
```

## Team & Supervision

Completed at **Lords Institute of Engineering and Technology** (Dept. of CSE — AIML, affiliated to Osmania University, 2025–2026):
- **Syed Nawaz Ali** · Mohammed Shahid Afridi · Mohd Hamdan · Mohammed Osman Khan
- **Guide:** Dr. Naiyer, Associate Professor

## Author Links

- Portfolio & Projects: [Syed Nawaz Ali on GitHub](https://github.com/syednawazali01)
- Related Seminar Repo: [xai-nids-technical-seminar](https://github.com/syednawazali01/xai-nids-technical-seminar)
