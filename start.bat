@echo off
title WasteVision AI Launcher
echo Starting WasteVision AI...

cd /d "%~dp0"

echo [1/2] Starting FastAPI Backend on http://127.0.0.1:8000 ...
start "WasteVision AI - Backend" cmd /k "cd /d "%~dp0backend" && .\.venv\Scripts\python.exe -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000"

echo [2/2] Starting React Frontend on http://localhost:5173 ...
start "WasteVision AI - Frontend" cmd /k "cd /d "%~dp0frontend" && npm.cmd run dev"

timeout /t 4 /nobreak >nul
start "" "http://localhost:5173"

echo.
echo WasteVision AI is launching!
echo   Frontend: http://localhost:5173
echo   Backend:  http://127.0.0.1:8000/docs
echo.
pause
