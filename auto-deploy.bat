@echo off
REM Auto-Deploy Script for GitHub Pages (Windows)
REM Works with Angular, React, Vue, or any project with GitHub Actions CI/CD

REM Configuration (Update these values for your project)
set USERNAME=AishwaryaKulkarni1801
set REPO_NAME=newFortestingcheck2
set BRANCH_NAME=main

echo 🚀 Starting auto-deployment for %USERNAME%/%REPO_NAME%...
echo 📅 Timestamp: %date% %time%
echo 🌿 Target branch: %BRANCH_NAME%
echo.

REM Check if we're in a git repository
git rev-parse --git-dir >nul 2>&1
if errorlevel 1 (
    echo ❌ Error: Not a git repository. Please run this script from your project root.
    pause
    exit /b 1
)

REM Check for uncommitted changes
git diff-index --quiet HEAD -- >nul 2>&1
if errorlevel 1 (
    echo 📦 Staging all changes...
    git add .
    
    REM Create commit with timestamp
    echo 💾 Committing changes with timestamp...
    git commit -m "Auto deploy: %date% %time%"
    
    REM Push to remote repository
    echo 📤 Pushing to origin/%BRANCH_NAME%...
    git push origin %BRANCH_NAME%
    
    echo.
    echo ✅ Successfully pushed changes to GitHub!
    echo 🔄 GitHub Actions workflow will now run automatically
    echo 🌐 Your app will be deployed to: https://%USERNAME%.github.io/%REPO_NAME%/
    echo.
    echo 📊 Check deployment status at:
    echo    https://github.com/%USERNAME%/%REPO_NAME%/actions
) else (
    echo ⚠️  No changes detected. Nothing to deploy.
)

echo.
pause
