@echo off
setlocal enabledelayedexpansion

:: Change directory to script folder
cd /d "%~dp0"

title GitHub Auto Uploader ^& Release Packager - MikroTik Netwatch Script

echo ===================================================
echo   GitHub Auto Uploader ^& Release Packager (v2.0)
echo   Repository: MikroTik-Netwatch-script
echo ===================================================
echo.

:: Check for --auto flag (unattended mode)
set "AUTO_MODE=0"
if /i "%~1"=="--auto" set "AUTO_MODE=1"

:: Check if there are uncommitted changes
set "HAS_CHANGES=0"
for /f "delims=" %%i in ('git status --porcelain') do set "HAS_CHANGES=1"

:: Check if local branch is ahead of origin/main (unpushed commits)
set "AHEAD_COUNT=0"
for /f %%i in ('git rev-list --count origin/main..HEAD 2^>nul') do set "AHEAD_COUNT=%%i"

if "%HAS_CHANGES%"=="0" if "%AHEAD_COUNT%"=="0" (
    echo [INFO] No local changes or unpushed commits. Everything is up to date.
    if "%AUTO_MODE%"=="1" goto :eof
    set /p "pkg_only=Build local release package anyway? (y/N): "
    if /i "!pkg_only!"=="y" goto :build_local_pkg
    goto :end_pause
)

:: Show current status
echo Current Git Status:
echo ---------------------------------------------------
git status -s
if not "%AHEAD_COUNT%"=="0" echo [INFO] Local branch has %AHEAD_COUNT% unpushed commit(s).
echo ---------------------------------------------------
echo.

:: Commit message (only needed if there are uncommitted changes)
set "msg="
if "%HAS_CHANGES%"=="1" (
    if "%AUTO_MODE%"=="0" (
        set /p "msg=Enter commit message (Press Enter for Auto timestamp): "
    )
    if "!msg!"=="" (
        set "msg=Update: %date% %time%"
    )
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
echo [1/5] Creating local release package in dist\ ...
if not exist dist mkdir dist
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$files = @('index.html','ping.html','README.md','SECURITY.md','robots.txt','sitemap.xml','upload.bat','VERSION','LICENSE') | Where-Object { Test-Path $_ };" ^
  "$dest = 'dist\MikroTik-Netwatch-script-v%BASE_VER%.zip';" ^
  "if (Test-Path $dest) { Remove-Item $dest -Force };" ^
  "Compress-Archive -Path $files -DestinationPath $dest -Force;" ^
  "Write-Host ('   Packaged: ' + $dest)"

if "%HAS_CHANGES%"=="0" if "%AHEAD_COUNT%"=="0" goto :end_pause

if "%HAS_CHANGES%"=="1" (
    echo [2/5] Staging changes...
    git add .

    echo [3/5] Committing changes...
    git commit -m "!msg!"
    if errorlevel 1 (
        echo [ERROR] Git commit failed.
        goto :end_pause
    )
) else (
    echo [2/5] No new file changes to stage.
    echo [3/5] Skipping commit ^(pushing existing local commit^).
)

echo [4/5] Syncing with GitHub ^(git pull --rebase origin main^)...
git pull --rebase origin main
if errorlevel 1 (
    echo.
    echo ===================================================
    echo   ERROR: Pull/rebase conflict! Please resolve conflicts.
    echo ===================================================
    goto :end_pause
)

echo [5/5] Pushing to GitHub ^(origin main^)...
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
