#!/bin/bash

# GitHub CLI Setup Commands
# Replace YOUR_GITHUB_USERNAME with your actual GitHub username

echo "Setting up GitHub repository..."

# Add remote (replace with your GitHub username)
git remote add origin https://github.com/YOUR_GITHUB_USERNAME/popology-site.git

# Create main branch and push
git branch -M main
git push -u origin main

echo "Repository pushed to GitHub!"
echo "Now go to: https://github.com/YOUR_GITHUB_USERNAME/popology-site/settings/pages"
echo "Enable GitHub Pages from main branch"