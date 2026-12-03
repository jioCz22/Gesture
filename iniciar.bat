@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Iniciando GestureChallenge en http://localhost:8000 ...
start "" "http://localhost:8000/index.html"
where python >nul 2>nul && (python -m http.server 8000 & goto :eof)
where py >nul 2>nul && (py -m http.server 8000 & goto :eof)
where npx >nul 2>nul && (npx --yes serve -l 8000 . & goto :eof)
echo.
echo No se encontro Python ni Node.js. Instala Python desde https://www.python.org/downloads/
echo (marca "Add Python to PATH") o copia esta carpeta a C:\xampp\htdocs\GestureV2 y abre
echo http://localhost/GestureV2/index.html con Apache de XAMPP encendido.
pause
