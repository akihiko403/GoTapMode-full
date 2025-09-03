@echo off
setlocal enabledelayedexpansion

:: GoTapMode - Start All Services
echo ========================================
echo      GoTapMode Development Server
echo ========================================
echo.

:: Set project root directory
set "PROJECT_ROOT=%~dp0"
cd /d "%PROJECT_ROOT%"

:: Check if PHP is available
php --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: PHP is not installed or not in PATH
    echo Please install PHP 8.3+ and add it to your PATH
    pause
    exit /b 1
)

:: Check if Node.js is available
node --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js is not installed or not in PATH
    echo Please install Node.js and add it to your PATH
    pause
    exit /b 1
)

:: Check if required files exist
if not exist "caddy.exe" (
    echo ERROR: caddy.exe not found in project root
    pause
    exit /b 1
)

if not exist "Caddyfile" (
    echo ERROR: Caddyfile not found in project root
    pause
    exit /b 1
)

echo Starting all services...
echo.

:: Start Laravel Backend (in background)
echo [1/3] Starting Laravel Backend...
start "Laravel Backend" cmd /c "cd backend && php artisan serve --host=127.0.0.1 --port=8000"
timeout /t 3 /nobreak >nul

:: Start Vue.js Frontend (in background)
echo [2/3] Starting Vue.js Frontend...
start "Vue.js Frontend" cmd /c "cd frontend && npm run dev:network-https"
timeout /t 5 /nobreak >nul

:: Start Caddy Proxy (in foreground)
echo [3/3] Starting Caddy HTTPS Proxy...
echo.
echo ========================================
echo          Services Started!
echo ========================================
echo.
echo Laravel Backend: http://127.0.0.1:8000
echo Vue.js Frontend: https://localhost:5173 (or configured port)
echo Caddy Proxy:     https://192.168.50.56:8443
echo.
echo Press Ctrl+C in any window to stop that service
echo Close all windows to stop all services
echo.
echo Opening browser...
start https://192.168.50.56:8443

:: Start Caddy (this will keep the main window open)
caddy.exe run --config Caddyfile

echo.
echo All services stopped.
pause