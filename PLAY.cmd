@echo off
cd /d "%~dp0"
title Dead Trail Demo
if exist "%~dp0serve.ps1" if exist "%~dp0index.html" if exist "%~dp0assets\" goto start
echo.
echo   The game is still inside the zip file, so it cannot start yet.
echo.
echo   1. Close this window.
echo   2. Right-click the zip file and choose "Extract All".
echo   3. Open the new folder and double-click PLAY.
echo.
pause
exit /b 1
:start
echo.
echo   DEAD TRAIL opens in your web browser. Chrome or Edge works best.
echo   Keep this window open while you play. Close it when you are done.
echo.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve.ps1" -Port 8195
if errorlevel 1 pause
