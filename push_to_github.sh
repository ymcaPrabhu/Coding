#!/bin/bash

echo "=== GitHub Repository Setup Script ==="
echo ""
echo "Please follow these steps:"
echo ""
echo "1. Go to https://github.com and sign in"
echo "2. Click the '+' icon in the top right corner"
echo "3. Select 'New repository'"
echo "4. Repository name: coding"
echo "5. Description: Thesis repository for AI-driven multi-telemetry cyber attack detection in cloud environments"
echo "6. Choose Public or Private as needed"
echo "7. Do NOT initialize with README (we already have content)"
echo "8. Click 'Create repository'"
echo ""
echo "After creating the repository, GitHub will show you commands."
echo "Use the commands below, replacing YOUR_USERNAME with your GitHub username:"
echo ""
echo "git remote add origin https://github.com/YOUR_USERNAME/coding.git"
echo "git branch -M main"
echo "git push -u origin main"
echo ""
echo "Press Enter to continue once you've created the repository..."
read

echo "Attempting to detect your GitHub username..."
GITHUB_USER=$(gh api user --jq '.login' 2>/dev/null)
if [ $? -eq 0 ]; then
    echo "Detected GitHub username: $GITHUB_USER"
    echo "Setting up remote..."
    git remote add origin https://github.com/$GITHUB_USER/coding.git
    git branch -M main
    echo "Pushing to GitHub..."
    git push -u origin main
    echo "Done! Your repository is now available at: https://github.com/$GITHUB_USER/coding"
else
    echo "Could not detect GitHub username automatically."
    echo "Please run these commands manually:"
    echo "git remote add origin https://github.com/YOUR_USERNAME/coding.git"
    echo "git branch -M main"
    echo "git push -u origin main"
fi
