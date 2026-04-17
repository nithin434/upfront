#!/bin/bash

# PUSH TO GITHUB SCRIPT
# Double-click this file or run: ./PUSH_NOW.sh

echo "🚀 UpFront Group - Push to GitHub"
echo "=================================="
echo ""

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR"

echo "📁 Working directory: $SCRIPT_DIR"
echo ""

# Check git status
echo "📊 Checking git status..."
git status --short
echo ""

# Stage all changes
echo "➕ Staging all changes..."
git add .
echo "✅ All changes staged"
echo ""

# Commit changes
echo "💾 Committing changes..."
if git diff --cached --quiet; then
    echo "ℹ️  No changes to commit"
else
    git commit -m "Update database schema and add documentation"
    echo "✅ Changes committed"
fi
echo ""

# Check if gh is installed
if ! command -v gh &> /dev/null; then
    echo "⚠️  GitHub CLI (gh) is not installed"
    echo ""
    echo "Installing GitHub CLI via Homebrew..."
    if command -v brew &> /dev/null; then
        brew install gh
        echo "✅ GitHub CLI installed"
    else
        echo "❌ Homebrew not found"
        echo ""
        echo "Please install GitHub CLI manually:"
        echo "  Visit: https://cli.github.com"
        echo ""
        echo "Or install Homebrew first:"
        echo "  /bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
        echo ""
        exit 1
    fi
    echo ""
fi

# Check authentication
echo "🔐 Checking GitHub authentication..."
if gh auth status &> /dev/null; then
    echo "✅ Already authenticated with GitHub"
else
    echo "⚠️  Not authenticated with GitHub"
    echo ""
    echo "Starting authentication process..."
    echo "Follow the prompts to authenticate:"
    echo "  1. Choose: GitHub.com"
    echo "  2. Choose: HTTPS"
    echo "  3. Choose: Login with a web browser"
    echo "  4. Copy the code and press Enter"
    echo "  5. Paste code in browser and authorize"
    echo ""
    gh auth login
    
    if gh auth status &> /dev/null; then
        echo "✅ Successfully authenticated"
    else
        echo "❌ Authentication failed"
        exit 1
    fi
fi
echo ""

# Push to GitHub
echo "⬆️  Pushing to GitHub..."
echo "Repository: https://github.com/Harshithmanidharkuruvella/upfrontgroup"
echo ""

if git push -u origin main --force; then
    echo ""
    echo "✅ ✅ ✅ SUCCESS! ✅ ✅ ✅"
    echo ""
    echo "🎉 Your code is now live on GitHub!"
    echo ""
    echo "🔗 View your repository:"
    echo "   https://github.com/Harshithmanidharkuruvella/upfrontgroup"
    echo ""
    echo "📝 Next steps:"
    echo "   1. Deploy to Vercel (see VERCEL_DEPLOYMENT.md)"
    echo "   2. Share the repository with your team"
    echo "   3. Set up branch protection rules on GitHub"
    echo ""
else
    echo ""
    echo "❌ Push failed"
    echo ""
    echo "🔧 Troubleshooting options:"
    echo ""
    echo "1. Try manual push:"
    echo "   git push -u origin main --force"
    echo ""
    echo "2. Check authentication:"
    echo "   gh auth status"
    echo ""
    echo "3. Re-authenticate:"
    echo "   gh auth login"
    echo ""
    echo "4. Use VS Code:"
    echo "   Open the project in VS Code and use the Source Control panel"
    echo ""
    echo "5. Use GitHub Desktop:"
    echo "   Download from https://desktop.github.com"
    echo ""
    echo "See AUTHENTICATE_AND_PUSH.md for detailed instructions"
    echo ""
    exit 1
fi
