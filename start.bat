@echo off
REM One-click launcher for the LexiBridge translator.
REM Starts a local server on port 8199 and opens it in your default browser.

set PORT=8199
set ROOT=%~dp0

REM Stop any previous instance on this port.
for /f "tokens=5" %%p in ('netstat -ano ^| findstr ":%PORT%" ^| findstr LISTENING') do (
  taskkill /F /PID %%p >nul 2>&1
)

start "" /b python "%ROOT%serve.py" %PORT%
timeout /t 2 /nobreak >nul
start "" "http://127.0.0.1:%PORT%/index.html"
echo LexiBridge is running at http://127.0.0.1:%PORT%/index.html
echo Close this window to stop the server.
