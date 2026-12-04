@echo off
setlocal enabledelayedexpansion

:: Change directory to script folder
cd /d "%~dp0"

title GitHub Auto Uploader & Release Packager - MikroTik Netwatch Script

echo ===================================================
echo   GitHub Auto Uploader ^& Release Packager (v2.0)
echo   Repository: MikroTik-Netwatch-script
echo ===================================================
echo.

:: Check for --auto flag (unattended mode)
set "AUTO_MODE=0"
if /i "%~1"=="--auto" set "AUTO_MODE=1"

:: Check if there are any updates to commit
for /f "delims=" %%i in ('git status --porcelain') do set "HAS_CHANGES=1"

if not defined HAS_CHANGES (
    echo [INFO] No local file changes detected. Working tree is clean.
    if "%AUTO_MODE%"=="1" goto :eof
    set /p "pkg_only=Build local release package anyway? (y/N): "
    if /i "!pkg_only!"=="y" goto :build_local_pkg
    goto :end_pause
)

:: Show current status
echo Current Git Status:
echo ---------------------------------------------------
git status -s
echo ---------------------------------------------------
echo.

:: Commit message
set "msg="
if "%AUTO_MODE%"=="0" (
    set /p "msg=Enter commit message (Press Enter for Auto timestamp): "
)
if "!msg!"=="" (
    set "msg=Update: %date% %time%"
)

:: Optional Release Tag
set "rel_tag="
if "%AUTO_MODE%"=="0" (
    set /p "rel_tag=Enter Release Tag e.g. v2.0.1 (Press Enter for GitHub Auto-Release): "
)

:build_local_pkg
:: Read base version from VERSION file if present
set "BASE_VER=2.0"
if exist VERSION (
    set /p BASE_VER=<VERSION
)

echo.
echo [1/4] Creating local release package in dist\ ...
if not exist dist mkdir dist
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$files = @('index.html','README.md','SECURITY.md','robots.txt','sitemap.xml','upload.bat','VERSION','LICENSE') | Where-Object { Test-Path $_ };" ^
  "$dest = 'dist\MikroTik-Netwatch-script-v%BASE_VER%.zip';" ^
  "if (Test-Path $dest) { Remove-Item $dest -Force };" ^
  "Compress-Archive -Path $files -DestinationPath $dest -Force;" ^
  "Write-Host ('   Packaged: ' + $dest)"

if not defined HAS_CHANGES goto :end_pause

echo [2/4] Staging changes...
git add .

echo [3/4] Committing changes...
git commit -m "!msg!"
if errorlevel 1 (
    echo [ERROR] Git commit failed.
    goto :end_pause
)

echo [4/4] Pushing to GitHub (origin main)...
git push origin main
if errorlevel 1 (
    echo.
    echo ===================================================
    echo   ERROR: Push failed! Check your internet/login.
    echo ===================================================
    goto :end_pause
)

:: Push manual tag if user entered one
if not "!rel_tag!"=="" (
    echo [TAG] Creating and pushing tag !rel_tag! ...
    git tag "!rel_tag!"
    git push origin "!rel_tag!"
)

echo.
echo ===================================================
echo   SUCCESS: Uploaded to GitHub!
echo   GitHub Actions will now auto-deploy Pages and
echo   auto-package ^& publish the GitHub Release.
echo ===================================================

:end_pause
echo.
if "%AUTO_MODE%"=="0" pause
