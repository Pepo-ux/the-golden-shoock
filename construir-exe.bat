@echo off
cd /d "%~dp0"
where node >nul 2>nul || (echo Instala Node.js desde https://nodejs.org y vuelve a ejecutar este archivo. & pause & exit /b)
call npm install
call npm run dist-win
echo.
echo Listo. Abre la carpeta dist\the-golden-sock-win32-x64 y ejecuta the-golden-sock.exe
pause
