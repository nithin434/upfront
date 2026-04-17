#!/bin/bash

# Push to GitHub Script
# This script will commit all changes and push to GitHub

set -e

echo "🚀 Starting GitHub push process..."
echo ""

# Navigate to project directory
cd "$(dirname "$0")"

echo "📁 Current directory: $(pwd)"
echo ""

# Check git status
echo "📊 Checking git status..."
git status
echo ""

# Stage all changes
echo "➕ Staging all changes..."
git add .
echo "✅ Changes staged"
echo ""

# Commit changes
echo "💾 Committing changes..."
if git commit -m "Update database schema and add documentation"; then
    echo "✅ Changes committed"
else
    echo "ℹ️  No changes to commit or commit failed"
fi
echo ""

# Check if gh is installed
if ! command -v gh &> /dev/null; then
    echo "⚠️  GitHub CLI (gh) is not installed"
    echo ""
    echo "Please install it using one of these methods:"
    echo "  1. Homebrew: brew install gh"
    echo "  2. Download from: https://cli.github.com"
    echo ""
    echo "After installation, run:"
    echo "  gh auth login"
    echo "  ./push-now.sh"
    exit 1
fi

# Check if authenticated
echo "🔐 Checking GitHub authentication..."
if ! gh auth status &> /dev/null; then
    echo "⚠️  Not authenticated with GitHub"
    echo ""
    echo "Running authentication..."
    gh auth login
fi
echo "✅ Authenticated with GitHub"
echo ""

# Push to GitHub
echo "⬆️  Pushing to GitHub..."
if git push -u origin main --force; then
    echo ""
    echo "✅ Successfully pushed to GitHub!"
    echo ""
    echo "🎉 Your code is now at:"
    echo "   https://github.com/Harshithmanidharkuruvella/upfrontgroup"
    echo ""
else
    echo ""
    echo "❌ Push failed"
    echo ""
    echo "Try these alternatives:"
    echo "  1. Use VS Code: Open Source Control panel and click 'Push'"
    echo "  2. Use GitHub Desktop: Download from https://desktop.github.com"
    echo "  3. Manual push: git push -u origin main --force"
    echo ""
fi
