@echo off
set "PORT=8787"
echo Stopping the clone server on port %PORT% ...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":%PORT%" ^| findstr "LISTENING"') do (
  taskkill /PID %%a /F >nul 2>&1
)
echo Done.
timeout /t 2 /nobreak >nul
