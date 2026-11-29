@echo off
echo === Risala - Demarrage ===
echo.

:: 1. Aller dans le dossier de ce fichier (racine du depot)
cd /d "%~dp0"

:: 2. Demarrer le serveur Python
echo Demarrage du serveur...
start "" python -m http.server 8888

:: 3. Attendre que le serveur soit disponible
timeout /t 2 /nobreak >nul

:: 4. Ouvrir les deux interfaces
start "" http://localhost:8888/index.html
start "" http://localhost:8888/scribe.html

echo.
echo Risala est lance : index.html (exploration) et scribe.html (transcription).
