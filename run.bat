@echo off
cd /d "%~dp0"

if not exist ".venv\installed.txt" (
    echo First run: setting up. This can take several minutes.
    python -m venv .venv || goto :error
    ".venv\Scripts\python.exe" -m pip install -r requirements.txt || goto :error
    echo done> ".venv\installed.txt"
)

echo.
echo When you see "Running on http://127.0.0.1:5000", open that address in your browser.
echo Press Ctrl+C here to stop the app.
echo.
".venv\Scripts\python.exe" app.py
goto :eof

:error
echo.
echo Setup failed. See "Fix common problems" in README.md.
pause
