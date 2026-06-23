@echo off
setlocal
cd /d "%~dp0"

set PORT=4173
set CODEX_PYTHON=C:\Users\adity\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe

echo Auralis Atelier local preview
echo.
echo Open this URL after the server starts:
echo http://127.0.0.1:%PORT%
echo.

where py >nul 2>nul
if %errorlevel%==0 (
  py -3 -m http.server %PORT%
  goto :eof
)

if exist "%CODEX_PYTHON%" (
  "%CODEX_PYTHON%" -m http.server %PORT%
  goto :eof
)

where python >nul 2>nul
if %errorlevel%==0 (
  python -m http.server %PORT%
  goto :eof
)

echo No usable Python command was found.
echo You can still open index.html directly in your browser.
echo Or install Python from https://www.python.org/downloads/windows/
pause
