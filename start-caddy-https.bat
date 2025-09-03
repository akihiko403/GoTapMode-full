@echo off
setlocal
cd /d %~dp0
if not exist caddy.exe (
  echo caddy.exe not found in %cd%. Place caddy.exe here or edit this script to point to it.
  pause
  exit /b 1
)
echo Starting Caddy HTTPS reverse proxy on https://192.168.50.56:8443 ...
"%cd%\caddy.exe" run --config "%cd%\Caddyfile"
endlocal



