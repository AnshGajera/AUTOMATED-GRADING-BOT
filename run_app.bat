@echo off
cd /d "D:\Internship\AUTO_GRADE BOT"
call venv\Scripts\activate.bat
python -m streamlit run app.py
pause
