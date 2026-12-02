@echo off
echo ========================================================
echo  FETCHING LIVE WEATHER, HEATWAVE & SOLAR TELEMETRY...
echo ========================================================
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\fetch_live_heatwave_solar.ps1"
echo.
echo [DONE] Live 168-hour Weather & Solar feed saved! Click Refresh in Power BI!
echo ========================================================
pause
