@echo off
setlocal
cd /d "%~dp0"
where node >nul 2>nul || (echo Node.js is required. Install the current LTS version from https://nodejs.org/ & pause & exit /b 1)
where py >nul 2>nul || (echo Python 3.10+ is required. Install Python and enable Add to PATH. & pause & exit /b 1)
if not exist "backend\.venv\Scripts\python.exe" (
  py -3 -m venv backend\.venv
  if errorlevel 1 (echo Could not create Python environment.&pause&exit /b 1)
)
backend\.venv\Scripts\python.exe -m pip install --disable-pip-version-check -r backend\requirements.txt
if errorlevel 1 (echo Python dependencies failed to install.&pause&exit /b 1)
start "ULTRON Local Core" /D "%~dp0backend" cmd /k ".venv\Scripts\python.exe -m uvicorn server:app --host 127.0.0.1 --port 8765"
if not exist "node_modules" npm install
if errorlevel 1 (echo Node dependencies failed to install.&pause&exit /b 1)
npm run dev
