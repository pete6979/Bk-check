@echo off
chcp 65001 >nul
cd /d "%~dp0"
where py >nul 2>nul
if %errorlevel%==0 (
  echo BK SureCheck is running at http://localhost:8000
  echo Press Ctrl+C to stop.
  py -m http.server 8000
  pause
  exit /b
)
where python >nul 2>nul
if %errorlevel%==0 (
  echo BK SureCheck is running at http://localhost:8000
  echo Press Ctrl+C to stop.
  python -m http.server 8000
  pause
  exit /b
)
echo Python was not found.
echo Please use the GitHub Pages URL shown in README-เริ่มใช้งาน.txt
pause
