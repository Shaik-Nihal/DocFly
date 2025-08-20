# Quick Vercel Deployment Script
# This script helps you deploy to Vercel (100% FREE, no billing required)

$ErrorActionPreference = "Stop"

Write-Host "🚀 Deploying DocFly to Vercel (FREE Hosting)..." -ForegroundColor Cyan

# Check if git is available
if (!(Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Git is not installed. Please install Git first:" -ForegroundColor Red
    Write-Host "   Download from: https://git-scm.com/download/windows" -ForegroundColor Yellow
    exit 1
}

# Check if this is a git repository
if (!(Test-Path ".git")) {
    Write-Host "📁 Initializing Git repository..." -ForegroundColor Green
    git init
    
    # Create .gitignore if it doesn't exist
    if (!(Test-Path ".gitignore")) {
        @"
__pycache__/
*.pyc
*.pyo
*.pyd
.env
.venv/
venv/
*.log
.cache/
.vscode/
node_modules/
.DS_Store
"@ | Out-File -FilePath ".gitignore" -Encoding UTF8
        Write-Host "✅ Created .gitignore file" -ForegroundColor Green
    }
    
    git add .
    git commit -m "Initial commit - DocFly AI README Generator"
    Write-Host "✅ Git repository initialized" -ForegroundColor Green
}

Write-Host "`n🌟 Next Steps to Deploy on Vercel:" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. 📂 Create GitHub Repository:" -ForegroundColor Yellow
Write-Host "   • Go to: https://github.com/new" -ForegroundColor White
Write-Host "   • Repository name: docfly" -ForegroundColor White
Write-Host "   • Make it public" -ForegroundColor White
Write-Host "   • Don't initialize with README (we already have files)" -ForegroundColor White
Write-Host ""

Write-Host "2. 📤 Push to GitHub:" -ForegroundColor Yellow
Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/docfly.git" -ForegroundColor White
Write-Host "   git branch -M main" -ForegroundColor White
Write-Host "   git push -u origin main" -ForegroundColor White
Write-Host ""

Write-Host "3. 🚀 Deploy to Vercel:" -ForegroundColor Yellow
Write-Host "   • Go to: https://vercel.com" -ForegroundColor White
Write-Host "   • Sign up with GitHub" -ForegroundColor White
Write-Host "   • Click 'Add New...' → 'Project'" -ForegroundColor White
Write-Host "   • Select your 'docfly' repository" -ForegroundColor White
Write-Host "   • Vercel will auto-detect Python app" -ForegroundColor White
Write-Host ""

Write-Host "4. 🔐 Add Environment Variables in Vercel:" -ForegroundColor Yellow
Write-Host "   • GITHUB_TOKEN = your_github_token" -ForegroundColor White
Write-Host "   • OPENROUTER_API_KEY = your_openrouter_key" -ForegroundColor White
Write-Host "   • FLASK_ENV = production" -ForegroundColor White
Write-Host ""

Write-Host "5. ✅ Click Deploy!" -ForegroundColor Yellow
Write-Host ""

Write-Host "🎉 Your app will be live at: https://docfly-yourusername.vercel.app" -ForegroundColor Green
Write-Host ""
Write-Host "💡 Benefits of Vercel:" -ForegroundColor Cyan
Write-Host "   ✅ 100% Free (no billing required)" -ForegroundColor Green
Write-Host "   ✅ Automatic HTTPS" -ForegroundColor Green
Write-Host "   ✅ Global CDN" -ForegroundColor Green
Write-Host "   ✅ Custom domains supported" -ForegroundColor Green
Write-Host "   ✅ Automatic deployments on git push" -ForegroundColor Green
Write-Host ""

Write-Host "🆘 Need help? Check: docs/ALTERNATIVE_HOSTING.md" -ForegroundColor Yellow

# Check if .env exists and remind about environment variables
if (Test-Path ".env") {
    Write-Host "⚠️  Don't forget to add your .env variables to Vercel dashboard!" -ForegroundColor Yellow
} else {
    Write-Host "⚠️  Don't forget to create .env file and add those variables to Vercel!" -ForegroundColor Yellow
}
