# 🚀 Vercel Deployment Guide

## Quick Deploy to Vercel (100% FREE)

### Step 1: Create GitHub Repository
1. Go to: **https://github.com/new**
2. Repository name: **docfly**
3. Make it **Public**
4. **Don't** initialize with README
5. Click **Create repository**

### Step 2: Push Your Code
```bash
git remote add origin https://github.com/YOUR_USERNAME/docfly.git
git branch -M main
git push -u origin main
```

### Step 3: Deploy to Vercel
1. Go to: **https://vercel.com**
2. **Sign up with GitHub**
3. Click **"Add New..." → "Project"**
4. **Select your 'docfly' repository**
5. **Add Environment Variables:**
   - `GITHUB_TOKEN` = your_github_token
   - `OPENROUTER_API_KEY` = your_openrouter_key
   - `FLASK_ENV` = production
6. **Click Deploy!**

### Step 4: Your App Goes Live! 🎉
Your app will be available at: `https://docfly-yourusername.vercel.app`

## Environment Variables Needed

Create these in Vercel dashboard:

```
GITHUB_TOKEN=your_github_personal_access_token
OPENROUTER_API_KEY=your_openrouter_api_key
FLASK_ENV=production
```

## Get Your API Keys

- **GitHub Token**: https://github.com/settings/tokens
- **OpenRouter Key**: https://openrouter.ai/keys (has free models!)

## Benefits of Vercel

✅ **100% FREE** (no billing ever required)  
✅ **Automatic HTTPS**  
✅ **Global CDN**  
✅ **Custom domains supported**  
✅ **Auto-deploy on git push**  

Perfect for personal projects and portfolios!
