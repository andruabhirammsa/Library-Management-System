@echo off
echo ========================================================
echo GitHub Deployment Script for Library Management System
echo ========================================================
echo.

set "repo_url=https://github.com/andruabhirammsa/Library-Management-System.git"

echo target URL: %repo_url%
echo.
echo Initializing Git...
git init

echo Adding files...
git add .

echo Committing...
git commit -m "Initial commit"

echo Setting main branch...
git branch -M main

echo Adding remote repository...
git remote remove origin 2>nul
git remote add origin "%repo_url%"

echo Pushing to GitHub...
git push -u origin main

echo.
echo ========================================================
if ERRORLEVEL 1 (
    echo An error occurred. Make sure Git is installed and you are logged into GitHub.
) else (
    echo Successfully pushed to GitHub!
)
echo ========================================================
pause
