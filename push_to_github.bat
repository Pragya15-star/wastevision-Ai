@echo off
title WasteVision AI - Push to GitHub
cd /d "%~dp0"

where git >nul 2>&1
if errorlevel 1 (
    echo Git is not installed. Installing Git via winget...
    winget install --id Git.Git -e --source winget --accept-package-agreements --accept-source-agreements
    echo.
    echo Please close this window and double-click push_to_github.bat again so Git PATH refreshes.
    pause
    exit /b 0
)

if not exist ".git" (
    git init
)

git config user.name >nul 2>&1
if errorlevel 1 (
    git config user.name "sandip6205"
)

git config user.email >nul 2>&1
if errorlevel 1 (
    git config user.email "sandip6205@users.noreply.github.com"
)

git add .
git commit -m "WasteVision AI complete platform"
git branch -M main
git remote remove origin >nul 2>&1
git remote add origin https://github.com/sandip6205/wastevisionai.git

echo.
echo Pushing to https://github.com/sandip6205/wastevisionai.git ...
echo (Sign in to GitHub if a browser login window appears.)
git push -u origin main

echo.
pause
