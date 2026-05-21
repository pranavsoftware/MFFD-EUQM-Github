#!/bin/bash
# MFFD-EUQM GitHub Upload Script
# This script automates the process of uploading the project to GitHub
# Usage: bash upload_to_github.sh

set -e  # Exit on error

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║  MFFD-EUQM: GitHub Upload Script                             ║"
echo "║  Multi-Domain Feature Fusion with Explainability              ║"
echo "║  Patent Protected by Government of India                      ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ ERROR: Git is not installed. Please install git first."
    exit 1
fi

# Get user input
echo "📝 Please provide the following information:"
echo ""

read -p "Enter your GitHub username: " GITHUB_USERNAME
read -p "Enter repository name (default: MFFD-EUQM): " REPO_NAME
REPO_NAME=${REPO_NAME:-MFFD-EUQM}

read -p "Repository will be PUBLIC or PRIVATE? (public/private, default: public): " REPO_VISIBILITY
REPO_VISIBILITY=${REPO_VISIBILITY:-public}

echo ""
echo "📋 Summary:"
echo "  GitHub Username: $GITHUB_USERNAME"
echo "  Repository Name: $REPO_NAME"
echo "  Visibility: $REPO_VISIBILITY"
echo "  Repository URL: https://github.com/$GITHUB_USERNAME/$REPO_NAME"
echo ""

# Confirm
read -p "Continue? (yes/no): " CONFIRM
if [[ $CONFIRM != "yes" ]]; then
    echo "❌ Upload cancelled."
    exit 0
fi

echo ""
echo "🔧 Initializing Git repository..."

# Initialize git if not already done
if [ ! -d .git ]; then
    echo "  Initializing new git repository..."
    git init
    git config user.email "$(git config --global user.email || echo 'your-email@example.com')"
    git config user.name "$(git config --global user.name || echo 'Your Name')"
else
    echo "  Git repository already initialized."
fi

echo ""
echo "📦 Adding files to git..."
git add .
git add -A

# Check if there are changes to commit
if git diff --cached --quiet; then
    echo "  ⚠️  No changes to commit."
else
    echo "  ✅ Files staged for commit"
fi

echo ""
echo "💾 Creating initial commit..."
git commit -m "Initial commit: MFFD-EUQM Audio Deepfake Detection System (Patent Protected)" 2>/dev/null || echo "  Files already committed"

echo ""
echo "🌿 Setting up main branch..."
if git rev-parse --verify main &> /dev/null; then
    echo "  Main branch already exists"
else
    git branch -M main
    echo "  ✅ Switched to main branch"
fi

echo ""
echo "🔗 Configuring remote repository..."

# Check if remote already exists
if git remote get-url origin &> /dev/null; then
    echo "  Remote 'origin' already configured"
    read -p "  Replace with new remote? (yes/no): " REPLACE_REMOTE
    if [[ $REPLACE_REMOTE == "yes" ]]; then
        git remote remove origin
        echo "  Removed old remote"
    else
        echo "  Using existing remote configuration"
    fi
fi

# Add remote if not exists
if ! git remote get-url origin &> /dev/null; then
    REMOTE_URL="https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
    echo "  Adding remote: $REMOTE_URL"
    git remote add origin "$REMOTE_URL"
fi

echo ""
echo "⚠️  IMPORTANT: Create repository on GitHub first!"
echo ""
echo "Steps to create repository on GitHub:"
echo "  1. Go to https://github.com/new"
echo "  2. Repository name: $REPO_NAME"
echo "  3. Visibility: $REPO_VISIBILITY"
echo "  4. DO NOT initialize with README (we have one)"
echo "  5. Click 'Create repository'"
echo ""
echo "Press ENTER when you have created the repository on GitHub..."
read

echo ""
echo "🚀 Pushing to GitHub..."
echo "  Pushing main branch..."

git push -u origin main --force

if [ $? -eq 0 ]; then
    echo ""
    echo "╔════════════════════════════════════════════════════════════════╗"
    echo "║  ✅ SUCCESS: Repository uploaded to GitHub!                   ║"
    echo "╚════════════════════════════════════════════════════════════════╝"
    echo ""
    echo "📊 Repository Details:"
    echo "  URL: https://github.com/$GITHUB_USERNAME/$REPO_NAME"
    echo ""
    echo "📝 Next Steps:"
    echo "  1. Visit your repository: https://github.com/$GITHUB_USERNAME/$REPO_NAME"
    echo "  2. Verify all files are present"
    echo "  3. Add repository topics (Tags) in Settings"
    echo "  4. Enable Discussions and Issues in Settings"
    echo "  5. Create a Release (optional)"
    echo "  6. Share the repository link"
    echo ""
    echo "📚 Important Files:"
    echo "  - README.md: Project overview and guide"
    echo "  - PATENT_NOTICE.md: Patent and legal information"
    echo "  - LICENSE: License terms"
    echo "  - GITHUB_UPLOAD_GUIDE.md: Upload instructions"
    echo ""
else
    echo ""
    echo "❌ ERROR: Failed to push to GitHub."
    echo ""
    echo "Troubleshooting:"
    echo "  1. Verify repository exists on GitHub"
    echo "  2. Check internet connection"
    echo "  3. Verify credentials: git config user.name && git config user.email"
    echo "  4. If using HTTPS, create Personal Access Token"
    echo "  5. Try: git remote set-url origin https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
    echo "  6. Then: git push -u origin main"
    exit 1
fi

echo ""
echo "🎉 GitHub upload script completed!"
