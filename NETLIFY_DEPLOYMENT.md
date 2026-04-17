# 🚀 Deploy to Netlify - Complete Guide

## ✅ Configuration Files Created

I've created the necessary configuration files:
- `netlify.toml` - Main Netlify configuration
- `apps/upfront/public/_redirects` - SPA routing configuration

## 🎯 Quick Deploy (3 Methods)

### Method 1: Netlify Dashboard (Easiest)

1. **Push to GitHub first** (if not done yet)
   ```bash
   cd ~/Downloads/Asset-Manager-1/Asset-Manager-1
   git add .
   git commit -m "Add Netlify configuration"
   git push origin main
   ```

2. **Go to Netlify**
   - Visit: https://app.netlify.com
   - Click "Add new site" → "Import an existing project"
   - Choose "GitHub"
   - Authorize Netlify to access your GitHub
   - Select repository: `upfrontgroup`

3. **Configure Build Settings** (should auto-detect from netlify.toml)
   - Base directory: `apps/upfront`
   - Build command: `cd ../.. && pnpm install && pnpm run build --filter @workspace/upfront`
   - Publish directory: `apps/upfront/dist/public`
   - Click "Deploy site"

4. **Set Environment Variables** (if needed)
   - Go to Site settings → Environment variables
   - Add any required variables from `.env.example`

### Method 2: Netlify CLI

```bash
# Install Netlify CLI
npm install -g netlify-cli

# Login to Netlify
netlify login

# Navigate to project
cd ~/Downloads/Asset-Manager-1/Asset-Manager-1

# Initialize Netlify site
netlify init

# Deploy
netlify deploy --prod
```

### Method 3: Drag and Drop (Manual Build)

```bash
# Build locally
cd ~/Downloads/Asset-Manager-1/Asset-Manager-1
pnpm install
pnpm run build --filter @workspace/upfront

# The build output is in: apps/upfront/dist/public
# Go to: https://app.netlify.com/drop
# Drag the apps/upfront/dist/public folder
```

## 🔧 Build Configuration Explained

### netlify.toml Settings

```toml
[build]
  base = "apps/upfront"                    # Where the frontend app is
  command = "cd ../.. && pnpm install && pnpm run build --filter @workspace/upfront"
  publish = "dist/public"                  # Where Vite outputs files
```

### Why These Settings?

- **base**: Tells Netlify the frontend is in `apps/upfront` subdirectory
- **command**: Installs dependencies and builds from monorepo root
- **publish**: Points to Vite's output directory (`dist/public`)
- **redirects**: Ensures SPA routing works (all routes → index.html)

## 🐛 Troubleshooting 404 Errors

### Issue: "Failed to load resource: 404"

**Cause**: Netlify can't find your built files

**Solutions**:

1. **Check Build Output**
   - In Netlify dashboard, go to "Deploys"
   - Click on the latest deploy
   - Check "Deploy log" for errors
   - Verify build completed successfully

2. **Verify Publish Directory**
   - Build should output to: `apps/upfront/dist/public`
   - Check locally: `ls apps/upfront/dist/public`
   - Should contain: `index.html`, `assets/`, etc.

3. **Check Base Directory**
   - In Netlify: Site settings → Build & deploy → Build settings
   - Base directory should be: `apps/upfront`
   - Publish directory should be: `dist/public`

4. **Verify netlify.toml**
   - Make sure `netlify.toml` is in the repository root
   - Push it to GitHub: `git add netlify.toml && git commit -m "Add Netlify config" && git push`

5. **Check _redirects File**
   - Should be in: `apps/upfront/public/_redirects`
   - Content: `/*    /index.html   200`
   - This file gets copied to build output automatically

### Issue: "Build Failed"

**Check these**:

1. **Node Version**
   ```toml
   [build.environment]
     NODE_VERSION = "20"
   ```

2. **pnpm Installation**
   - Netlify should auto-detect pnpm from `pnpm-lock.yaml`
   - If not, add to netlify.toml:
   ```toml
   [build.environment]
     NPM_FLAGS = "--legacy-peer-deps"
   ```

3. **Build Command**
   - Test locally first:
   ```bash
   cd ~/Downloads/Asset-Manager-1/Asset-Manager-1
   pnpm install
   pnpm run build --filter @workspace/upfront
   ```

### Issue: "Routes Don't Work (404 on refresh)"

**Solution**: The `_redirects` file handles this

- File location: `apps/upfront/public/_redirects`
- Content: `/*    /index.html   200`
- This ensures all routes go to index.html for client-side routing

## 📊 Verify Deployment

After deployment:

1. **Check Build Log**
   - Netlify dashboard → Deploys → Latest deploy
   - Look for: "Site is live"
   - Check for any warnings or errors

2. **Test Your Site**
   - Visit the Netlify URL (e.g., `your-site.netlify.app`)
   - Test navigation between pages
   - Check browser console for errors
   - Test on mobile

3. **Check Files**
   - In Netlify dashboard, go to "Deploys"
   - Click "Preview deploy"
   - Verify all files are present

## 🎨 Custom Domain (Optional)

1. Go to: Site settings → Domain management
2. Click "Add custom domain"
3. Enter your domain (e.g., `upfrontgroup.com`)
4. Follow DNS configuration instructions
5. Netlify provides free SSL certificate

## 🔒 Environment Variables

If your app needs environment variables:

1. Go to: Site settings → Environment variables
2. Click "Add a variable"
3. Add variables from your `.env.example`:
   - `VITE_API_URL` - Your API endpoint
   - `VITE_APP_NAME` - App name
   - etc.

## 🚀 Continuous Deployment

Once set up, Netlify automatically:
- Deploys when you push to `main` branch
- Creates preview deployments for pull requests
- Runs build checks before deploying

## 📝 Quick Checklist

Before deploying:
- [ ] Push code to GitHub
- [ ] `netlify.toml` is in repository root
- [ ] `_redirects` file is in `apps/upfront/public/`
- [ ] Build works locally: `pnpm run build --filter @workspace/upfront`
- [ ] Environment variables are set (if needed)

## 🆘 Still Having Issues?

1. **Check Netlify Build Log**
   - Most issues are visible in the build log
   - Look for red error messages

2. **Test Local Build**
   ```bash
   cd ~/Downloads/Asset-Manager-1/Asset-Manager-1
   rm -rf apps/upfront/dist
   pnpm install
   pnpm run build --filter @workspace/upfront
   ls -la apps/upfront/dist/public
   ```

3. **Verify File Structure**
   ```
   apps/upfront/dist/public/
   ├── index.html          ← Must exist
   ├── assets/             ← CSS, JS files
   ├── _redirects          ← SPA routing
   └── favicon.svg
   ```

4. **Contact Support**
   - Netlify Support: https://answers.netlify.com
   - Include: Build log, error messages, repository URL

## 🎉 Success!

Once deployed, your site will be live at:
- Netlify URL: `https://your-site-name.netlify.app`
- Custom domain: `https://yourdomain.com` (if configured)

Share the link and enjoy your deployed site! 🚀

---

**Need help with Vercel instead?** See `VERCEL_DEPLOYMENT.md`
