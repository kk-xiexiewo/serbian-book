@echo off
chcp 65001 >nul
title Serbian Trainer Phone App
cd /d "%~dp0"
echo.
echo Serbian Trainer is starting...
echo.
for /f "usebackq tokens=*" %%i in (`powershell -NoProfile -Command "(Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.IPAddress -notlike '127.*' -and $_.PrefixOrigin -ne 'WellKnown' } | Select-Object -First 1 -ExpandProperty IPAddress)"`) do set LAN_IP=%%i
if "%LAN_IP%"=="" set LAN_IP=127.0.0.1
echo Open this address on your phone while it is on the same Wi-Fi:
echo.
echo   http://%LAN_IP%:8765/index.html?v=4
echo.
echo Then use browser menu: Add to Home Screen / Install app.
echo Keep this window open while you use the phone version.
echo.
"C:\Users\PC\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe" -m http.server 8765 --bind 0.0.0.0
pause
