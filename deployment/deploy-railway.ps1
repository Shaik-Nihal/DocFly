# Railway Deployment Script
# Railway offers $5/month free credit (no billing required initially)

$ErrorActionPreference = "Stop"

Write-Host "🚂 Deploying DocFly to Railway..." -ForegroundColor Cyan

# Check if npm is available (needed for Railway CLI)
if (!(Get-Command npm -ErrorAction SilentlyContinue)) {
    Write-Host "❌ npm is not installed. Installing Node.js..." -ForegroundColor Red
    Write-Host "   Download from: https://nodejs.org" -ForegroundColor Yellow
    Write-Host "   Or run: winget install OpenJS.NodeJS" -ForegroundColor Yellow
    exit 1
}

# Check if Railway CLI is installed
if (!(Get-Command railway -ErrorAction SilentlyContinue)) {
    Write-Host "📦 Installing Railway CLI..." -ForegroundColor Green
    npm install -g @railway/cli
    
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Failed to install Railway CLI" -ForegroundColor Red
        exit 1
    }
    
    Write-Host "✅ Railway CLI installed" -ForegroundColor Green
}

Write-Host "🔐 Logging into Railway..." -ForegroundColor Green
Write-Host "   (This will open your browser for authentication)" -ForegroundColor Yellow

railway login

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Failed to login to Railway" -ForegroundColor Red
    exit 1
}

Write-Host "🚀 Deploying to Railway..." -ForegroundColor Green
railway up

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Deployment failed" -ForegroundColor Red
    exit 1
}

Write-Host "🔐 Setting environment variables..." -ForegroundColor Green

# Set environment variables from .env file if it exists
if (Test-Path ".env") {
    Get-Content ".env" | ForEach-Object {
        $line = $_.Trim()
        if ($line -and !$line.StartsWith("#")) {
            $parts = $line.Split("=", 2)
            if ($parts.Length -eq 2) {
                $key = $parts[0].Trim()
                $value = $parts[1].Trim().Trim('"')
                
                Write-Host "Setting $key..." -ForegroundColor Gray
                railway variables set "$key=$value"
            }
        }
    }
} else {
    Write-Host "⚠️  No .env file found. You'll need to set environment variables manually:" -ForegroundColor Yellow
    Write-Host "   railway variables set GITHUB_TOKEN=your_token" -ForegroundColor White
    Write-Host "   railway variables set OPENROUTER_API_KEY=your_key" -ForegroundColor White
}

Write-Host ""
Write-Host "🎉 Deployment completed!" -ForegroundColor Green
Write-Host "📱 Your app should be live. Check Railway dashboard for URL." -ForegroundColor Cyan
Write-Host "🌐 Railway Dashboard: https://railway.app/dashboard" -ForegroundColor White
Write-Host ""
Write-Host "💡 Railway Benefits:" -ForegroundColor Cyan
Write-Host "   ✅ $5 free credit monthly" -ForegroundColor Green
Write-Host "   ✅ No billing required initially" -ForegroundColor Green
Write-Host "   ✅ Database included" -ForegroundColor Green
Write-Host "   ✅ Easy scaling" -ForegroundColor Green
