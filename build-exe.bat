@echo off
setlocal
cd /d "%~dp0"

echo ========================================
echo       Click Pilot - EXE Builder
echo ========================================

where uv >nul 2>nul
if errorlevel 1 (
    echo ERROR: uv was not found.
    echo Install uv from https://docs.astral.sh/uv/getting-started/installation/
    pause
    exit /b 1
)

echo.
echo [1/2] Installing project and build dependencies...
uv sync --group dev
if errorlevel 1 (
    echo ERROR: Dependency installation failed.
    pause
    exit /b 1
)

echo.
echo [2/2] Building Click Pilot.exe...
uv run pyinstaller --noconfirm --clean --windowed --onefile --name "Click Pilot" app.py
if errorlevel 1 (
    echo ERROR: PyInstaller build failed.
    pause
    exit /b 1
)

echo.
echo SUCCESS: dist\Click Pilot.exe
echo.
pause
