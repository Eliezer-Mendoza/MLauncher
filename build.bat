@echo off
setlocal enabledelayedexpansion

echo Compilando MLauncher (.exe)...

cd /d "%~dp0"

python -m PyInstaller --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] PyInstaller no esta instalado. Ejecuta: pip install -r requirements.txt
    pause
    exit /b 1
)

python -m PyInstaller ^
    --onefile ^
    --windowed ^
    --noconfirm ^
    --name "MLauncher" ^
    --collect-all customtkinter ^
    --collect-all tkinterdnd2 ^
    main.py

if errorlevel 1 (
    echo [ERROR] Fallo la compilacion de MLauncher.
    pause
    exit /b 1
)

echo [OK] Ejecutable generado en: "%~dp0dist\MLauncher.exe"
pause
