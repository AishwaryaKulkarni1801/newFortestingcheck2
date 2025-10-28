#!/bin/bash

# Auto-Deploy Script for GitHub Pages
# Works with Angular, React, Vue, or any project with GitHub Actions CI/CD

# Configuration (Update these values for your project)
USERNAME="AishwaryaKulkarni1801"
REPO_NAME="newFortestingcheck2"
BRANCH_NAME="main"

echo "🚀 Starting auto-deployment for ${USERNAME}/${REPO_NAME}..."
echo "📅 Timestamp: $(date '+%Y-%m-%d %H:%M:%S')"
echo "🌿 Target branch: ${BRANCH_NAME}"
echo ""

# Check if we're in a git repository
if ! git rev-parse --git-dir > /dev/null 2>&1; then
    echo "❌ Error: Not a git repository. Please run this script from your project root."
    exit 1
fi

# Check for uncommitted changes
if git diff-index --quiet HEAD --; then
    echo "⚠️  No changes detected. Nothing to deploy."
    exit 0
fi

# Stage all changes
echo "📦 Staging all changes..."
git add .

# Create commit with timestamp
COMMIT_MESSAGE="Auto deploy: $(date '+%Y-%m-%d %H:%M:%S')"
echo "💾 Committing changes: ${COMMIT_MESSAGE}"
git commit -m "${COMMIT_MESSAGE}"

# Push to remote repository
echo "📤 Pushing to origin/${BRANCH_NAME}..."
git push origin "${BRANCH_NAME}"

echo ""
echo "✅ Successfully pushed changes to GitHub!"
echo "🔄 GitHub Actions workflow will now run automatically"
echo "🌐 Your app will be deployed to: https://${USERNAME}.github.io/${REPO_NAME}/"
echo ""
echo "📊 Check deployment status at:"
echo "   https://github.com/${USERNAME}/${REPO_NAME}/actions"
