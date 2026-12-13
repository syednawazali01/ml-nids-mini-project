@echo off
echo ==============================================================
echo  Network Intrusion Detection System (NIDS) - Windows Launcher
echo ==============================================================
echo.
echo NOTE: For live packet capture to work, please make sure you 
echo right-clicked this file and selected "Run as Administrator"!
echo.
echo Starting the NIDS Application...
echo.

:: Check if the virtual environment exists
if exist ".venv\Scripts\activate.bat" (
    echo Activating Virtual Environment...
    call .venv\Scripts\activate.bat
) else (
    echo Virtual Environment not found. Running with global Python...
)

:: Run the Streamlit app
echo Running Streamlit app...
python -m streamlit run app.py

pause
