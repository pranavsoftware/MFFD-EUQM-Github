@echo off
REM MFFD-EUQM GitHub Upload Script for Windows
REM This script automates the process of uploading the project to GitHub
REM Usage: upload_to_github.bat

setlocal enabledelayedexpansion

echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║  MFFD-EUQM: GitHub Upload Script (Windows)                    ║
echo ║  Multi-Domain Feature Fusion with Explainability              ║
echo ║  Patent Protected by Government of India                      ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

REM Check if git is installed
git --version >nul 2>&1
if errorlevel 1 (
    echo ❌ ERROR: Git is not installed. Please install git first.
    echo.
    echo Download from: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo.
echo 📝 Please provide the following information:
echo.

set /p GITHUB_USERNAME="Enter your GitHub username: "
set /p REPO_NAME="Enter repository name (default: MFFD-EUQM): "
if "!REPO_NAME!"=="" set REPO_NAME=MFFD-EUQM

set /p REPO_VISIBILITY="Repository visibility - PUBLIC or PRIVATE? (default: public): "
if "!REPO_VISIBILITY!"=="" set REPO_VISIBILITY=public

echo.
echo 📋 Summary:
echo   GitHub Username: !GITHUB_USERNAME!
echo   Repository Name: !REPO_NAME!
echo   Visibility: !REPO_VISIBILITY!
echo   Repository URL: https://github.com/!GITHUB_USERNAME!/!REPO_NAME!
echo.

set /p CONFIRM="Continue? (yes/no): "
if not "!CONFIRM!"=="yes" (
    echo ❌ Upload cancelled.
    exit /b 0
)

echo.
echo 🔧 Initializing Git repository...

if not exist .git (
    echo   Initializing new git repository...
    call git init
    call git config user.email "your-email@example.com"
    call git config user.name "Your Name"
    echo   ✅ Git initialized
) else (
    echo   Git repository already initialized.
)

echo.
echo 📦 Adding files to git...
call git add .
echo   ✅ Files staged for commit

echo.
echo 💾 Creating initial commit...
call git commit -m "Initial commit: MFFD-EUQM Audio Deepfake Detection System (Patent Protected)" 2>nul
if errorlevel 1 (
    echo   Files already committed or no changes
) else (
    echo   ✅ Initial commit created
)

echo.
echo 🌿 Setting up main branch...
call git branch -M main >nul 2>&1
echo   ✅ Main branch ready

echo.
echo 🔗 Configuring remote repository...

set REMOTE_URL=https://github.com/!GITHUB_USERNAME!/!REPO_NAME!.git

call git remote remove origin >nul 2>&1
echo   Adding remote: !REMOTE_URL!
call git remote add origin !REMOTE_URL!

echo.
echo ⚠️  IMPORTANT: Create repository on GitHub first!
echo.
echo Steps to create repository on GitHub:
echo   1. Go to https://github.com/new
echo   2. Repository name: !REPO_NAME!
echo   3. Visibility: !REPO_VISIBILITY!
echo   4. DO NOT initialize with README (we have one)
echo   5. Click 'Create repository'
echo.
pause

echo.
echo 🚀 Pushing to GitHub...
echo   Pushing main branch...

call git push -u origin main --force

if errorlevel 1 (
    echo.
    echo ❌ ERROR: Failed to push to GitHub.
    echo.
    echo Troubleshooting:
    echo   1. Verify repository exists on GitHub
    echo   2. Check internet connection
    echo   3. Verify credentials in git config
    echo   4. If using HTTPS, create Personal Access Token
    echo   5. Try: git remote set-url origin https://github.com/!GITHUB_USERNAME!/!REPO_NAME!.git
    echo   6. Then: git push -u origin main
    echo.
    pause
    exit /b 1
) else (
    echo.
    echo ╔════════════════════════════════════════════════════════════════╗
    echo ║  ✅ SUCCESS: Repository uploaded to GitHub!                   ║
    echo ╚════════════════════════════════════════════════════════════════╝
    echo.
    echo 📊 Repository Details:
    echo   URL: https://github.com/!GITHUB_USERNAME!/!REPO_NAME!
    echo.
    echo 📝 Next Steps:
    echo   1. Visit your repository: https://github.com/!GITHUB_USERNAME!/!REPO_NAME!
    echo   2. Verify all files are present
    echo   3. Add repository topics (Tags) in Settings
    echo   4. Enable Discussions and Issues in Settings
    echo   5. Create a Release (optional)
    echo   6. Share the repository link
    echo.
    echo 📚 Important Files:
    echo   - README.md: Project overview and guide
    echo   - PATENT_NOTICE.md: Patent and legal information
    echo   - LICENSE: License terms
    echo   - GITHUB_UPLOAD_GUIDE.md: Upload instructions
    echo.
)

echo.
echo 🎉 GitHub upload script completed!
echo.
pause
