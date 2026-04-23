@echo off
chcp 65001 >nul
echo ╔══════════════════════════════════════════════════════════╗
echo ║         Cafe TechFuision - GitHub Uploader             ║
echo ╚══════════════════════════════════════════════════════════╝
echo.

REM Check for Git
where git >nul 2>&1
if %errorlevel% neq 0 (
    echo [✗] Git is NOT installed on your system.
    echo.
    echo Please install Git first:
    echo   https://git-scm.com/download/win
    echo.
    echo After installation, RESTART your terminal/VS Code and run this script again.
    pause
    exit /b 1
)

echo [✓] Git found!
echo.

REM Initialize git if not already
echo [1/5] Initializing Git repository...
if not exist .git (
    git init
) else (
    echo     Git already initialized. Skipping...
)

REM Add all files
echo [2/5] Adding files to staging...
git add .

REM Commit
echo [3/5] Creating commit...
git commit -m "Initial commit: Cafe TechFuision project"

REM Ask for GitHub repo URL
echo.
echo [4/5] Connecting to GitHub...
echo.
echo Have you already created a repository on GitHub?
echo If NO, create one first at: https://github.com/new
echo.
set /p repo_url="Paste your GitHub repository URL (e.g., https://github.com/username/repo.git): "

if "%repo_url%"=="" (
    echo [✗] No URL provided. Exiting.
    pause
    exit /b 1
)

REM Rename branch to main and set upstream
echo [5/5] Pushing to GitHub...
git branch -M main
git remote add origin %repo_url% 2>nul || git remote set-url origin %repo_url%
git push -u origin main

if %errorlevel% neq 0 (
    echo.
    echo [✗] Push failed. Common issues:
    echo   - Check your internet connection
echo   - Make sure the repository URL is correct
echo   - You may need to authenticate with GitHub
echo.
    echo If prompted for credentials, use a Personal Access Token:
echo   https://github.com/settings/tokens
echo.
    pause
    exit /b 1
)

echo.
echo ╔══════════════════════════════════════════════════════════╗
echo ║  SUCCESS! Project uploaded to GitHub!                   ║
echo ╚══════════════════════════════════════════════════════════╝
echo.
pause

