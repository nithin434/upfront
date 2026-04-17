#!/bin/bash

# Fix Netlify Deployment Script
# This script commits the Netlify configuration and pushes to GitHub

echo "🔧 Fixing Netlify Deployment Configuration"
echo "=========================================="
echo ""

# Navigate to project directory
cd "$(dirname "$0")"

echo "📁 Current directory: $(pwd)"
echo ""

# Stage Netlify configuration files
echo "➕ Staging Netlify configuration files..."
git add netlify.toml
git add apps/upfront/public/_redirects
git add NETLIFY_DEPLOYMENT.md
git add fix-netlify.sh
echo "✅ Files staged"
echo ""

# Commit changes
echo "💾 Committing Netlify configuration..."
if git commit -m "Add Netlify configuration and fix 404 errors"; then
    echo "✅ Changes committed"
else
    echo "ℹ️  No changes to commit or commit failed"
fi
echo ""

# Push to GitHub
echo "⬆️  Pushing to GitHub..."
if git push origin main; then
    echo ""
    echo "✅ Successfully pushed to GitHub!"
    echo ""
    echo "🎯 Next Steps:"
    echo ""
    echo "1. Go to Netlify: https://app.netlify.com"
    echo "2. Your site should automatically redeploy"
    echo "3. Wait for build to complete (2-3 minutes)"
    echo "4. Check your site - the 404 error should be fixed!"
    echo ""
    echo "If this is your first deployment:"
    echo "1. Go to: https://app.netlify.com"
    echo "2. Click 'Add new site' → 'Import an existing project'"
    echo "3. Choose GitHub and select 'upfrontgroup' repository"
    echo "4. Netlify will auto-detect settings from netlify.toml"
    echo "5. Click 'Deploy site'"
    echo ""
    echo "📚 For detailed instructions, see: NETLIFY_DEPLOYMENT.md"
    echo ""
else
    echo ""
    echo "❌ Push failed"
    echo ""
    echo "You may need to authenticate first:"
    echo "  brew install gh"
    echo "  gh auth login"
    echo "  git push origin main"
    echo ""
    echo "Or see: AUTHENTICATE_AND_PUSH.md"
    echo ""
fi
