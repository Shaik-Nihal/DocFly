# 🚀 Free Tier Deployment Guide

## Quick Setup (5 minutes)

### Step 1: Prerequisites
1. **Google Cloud Account**: [cloud.google.com](https://cloud.google.com) - Free trial gives $300 credits
2. **Docker Desktop**: [docker.com/products/docker-desktop](https://docker.com/products/docker-desktop)

### Step 2: Enable Billing
1. Go to [Google Cloud Console](https://console.cloud.google.com/billing)
2. Create or link a billing account (required for Cloud Run, but usage stays free)
3. Don't worry - free tier is very generous!

### Step 3: Configure Environment
```powershell
# Copy environment template
Copy-Item .env.example .env

# Edit .env with your API keys (use any text editor)
notepad .env
```

Required API keys:
- `GITHUB_TOKEN`: [Create here](https://github.com/settings/tokens)
- `OPENROUTER_API_KEY`: [Get free key](https://openrouter.ai/keys) (Recommended)

### Step 4: Deploy
```powershell
# One command to deploy everything!
.\deployment\deploy-free-tier.ps1
```

That's it! Your app will be live at `https://your-project-id.web.app`

## What Gets Deployed

- **Firebase Hosting**: Serves your web app (100% free)
- **Cloud Run**: Runs your Python Flask app (free up to 2M requests/month)
- **Container Registry**: Stores your app image (0.5 GB free)
- **SSL Certificate**: Automatic HTTPS (free)

## Expected Costs

- **Month 1-12**: $0 (free tier covers everything)
- **High usage**: $2-5/month maximum
- **Enterprise usage**: $10-20/month

## Troubleshooting

### Docker not found
```powershell
# Install Docker Desktop from docker.com
# Restart PowerShell after installation
```

### Billing not enabled
```powershell
# Go to: https://console.cloud.google.com/billing
# Link a payment method (won't be charged in free tier)
```

### API keys missing
```powershell
# Edit .env file with your API keys
notepad .env
```

## Free Tier Limits

You get these limits **every month for free**:

- **2,000,000 requests** to your app
- **180,000 CPU seconds** of processing
- **360,000 MB-seconds** of memory
- **10 GB** of hosting storage
- **360 MB/day** of hosting transfer

Perfect for personal projects and small business tools!

## Next Steps

After deployment:
1. Visit your live app URL
2. Test README generation with your repos
3. Share with friends and colleagues
4. Monitor usage in Google Cloud Console

## Support

Need help? Check:
- [Free Tier Guide](FREE_TIER_GUIDE.md)
- [Google Cloud Support](https://cloud.google.com/support)
- [Firebase Documentation](https://firebase.google.com/docs)

Happy deploying! 🎉
