@echo off
chcp 65001 >nul
REM Genere arbo.txt (avec dates) dans le dossier du .bat, via PowerShell (pas besoin de Python)
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0arbo.ps1"
if errorlevel 1 (
    echo.
    echo Une erreur s'est produite.
    pause
)
