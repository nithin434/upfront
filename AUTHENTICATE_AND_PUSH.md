# 🔐 Authenticate and Push to GitHub

The push failed because GitHub needs authentication. Here are your options:

---

## ✅ Option 1: Use GitHub CLI (Easiest)

### Step 1: Install GitHub CLI
```bash
brew install gh
```

### Step 2: Login
```bash
gh auth login
```

Follow the prompts:
- What account? **GitHub.com**
- Protocol? **HTTPS**
- Authenticate? **Login with a web browser**
- Copy the code and press Enter

### Step 3: Push
```bash
cd ~/Downloads/Asset-Manager-1/Asset-Manager-1
git push -u origin main --force
```

---

## ✅ Option 2: Use Personal Access Token

### Step 1: Create Token
1. Go to: https://github.com/settings/tokens
2. Click "Generate new token" → "Generate new token (classic)"
3. Name: "UpFront Deploy"
4. Select scopes: **repo** (all checkboxes)
5. Click "Generate token"
6. **COPY THE TOKEN** (you won't see it again!)

### Step 2: Push with Token
```bash
cd ~/Downloads/Asset-Manager-1/Asset-Manager-1

# Use this format (replace YOUR_TOKEN with the token you copied):
git remote set-url origin https://YOUR_TOKEN@github.com/Harshithmanidharkuruvella/upfrontgroup.git

git push -u origin main --force
```

---

## ✅ Option 3: Use SSH (Most Secure)

### Step 1: Generate SSH Key
```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
```

Press Enter for all prompts (use defaults).

### Step 2: Add SSH Key to GitHub
```bash
# Copy your public key
cat ~/.ssh/id_ed25519.pub
```

1. Go to: https://github.com/settings/keys
2. Click "New SSH key"
3. Paste the key
4. Click "Add SSH key"

### Step 3: Change Remote to SSH
```bash
cd ~/Downloads/Asset-Manager-1/Asset-Manager-1

git remote set-url origin git@github.com:Harshithmanidharkuruvella/upfrontgroup.git

git push -u origin main --force
```

---

## ✅ Option 4: Use VS Code (Visual Interface)

1. Open VS Code
2. Open folder: `Asset-Manager-1`
3. Click Source Control icon (left sidebar)
4. Click "..." → "Push"
5. VS Code will prompt you to sign in to GitHub
6. Follow the authentication flow
7. Push will complete automatically

---

## ✅ Option 5: Use GitHub Desktop

1. Download: https://desktop.github.com
2. Install and open
3. Sign in to GitHub
4. Add repository: `~/Downloads/Asset-Manager-1/Asset-Manager-1`
5. Click "Publish repository"
6. Repository name: `upfrontgroup`
7. Click "Publish"

---

## 🎯 Recommended: GitHub CLI (Option 1)

This is the easiest and most straightforward method:

```bash
# Install
brew install gh

# Login (opens browser)
gh auth login

# Push
cd ~/Downloads/Asset-Manager-1/Asset-Manager-1
git push -u origin main --force
```

---

## ✅ Verify Success

After pushing, check:
https://github.com/Harshithmanidharkuruvella/upfrontgroup

You should see all your files!

---

## 🐛 Troubleshooting

### "gh: command not found"
Install GitHub CLI:
```bash
brew install gh
```

### "Permission denied (publickey)"
Your SSH key isn't set up. Use Option 1 (GitHub CLI) or Option 2 (Token) instead.

### "Authentication failed"
Your credentials are incorrect. Try GitHub CLI (Option 1) for easiest authentication.

---

**Choose the method that works best for you!** 🚀
