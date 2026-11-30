@echo off
title MY MONEY - Local App
cd /d "%~dp0"
echo Starting MY MONEY...
where py >nul 2>nul
if %errorlevel%==0 (
    start "MY MONEY server" cmd /k "cd /d ""%~dp0"" && py -m http.server 8000"
) else (
    where python >nul 2>nul
    if %errorlevel%==0 (
        start "MY MONEY server" cmd /k "cd /d ""%~dp0"" && python -m http.server 8000"
    ) else (
        echo Python was not found. Please install Python 3 from python.org, then try again.
        pause
        exit /b 1
    )
)
timeout /t 2 /nobreak >nul
start "" "http://localhost:8000"
echo.
echo MY MONEY should now open in your browser.
echo Keep the black server window open while using the app.
echo Close that server window when you finish.
pause
