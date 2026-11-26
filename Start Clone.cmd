@echo off
title United Carriers Clone
cd /d "%~dp0"
set "PORT=8787"
set "PY=C:\Users\LENOVO\AppData\Local\hermes\tools\python-3.14.7+20260901-win32-x64\python.exe"
if not exist "%PY%" set "PY=python"

echo.
echo   Two Lives. One Delta. - interactive term work
echo   http://127.0.0.1:%PORT%/term-work.html
echo.
echo   Homepage clone
echo   http://127.0.0.1:%PORT%/
echo.
echo   Keep this window open while viewing the site.
echo   Close it to stop the local server.
echo.

start "" /b "%PY%" -m http.server %PORT% --bind 127.0.0.1
timeout /t 1 /nobreak >nul
start "" "http://127.0.0.1:%PORT%/term-work.html"
pause >nul
