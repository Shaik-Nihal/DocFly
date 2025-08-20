# DocFly - AI GitHub README Generator 🚀

Generate professional GitHub READMEs with AI power - **Optimized for Google Cloud Free Tier**

[![Deploy Status](https://img.shields.io/badge/deploy-ready-green.svg)](.) 
[![Free Tier](https://img.shields.io/badge/cost-free%20tier-blue.svg)](docs/FREE_TIER_GUIDE.md)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

## ✨ Features

- 🤖 **AI-Powered**: Generate comprehensive READMEs using multiple AI providers
- 🔄 **Multi-Provider Support**: OpenRouter, OpenAI, Anthropic, Google AI
- 📊 **Smart Analysis**: Analyzes your repository structure and dependencies
- 🎨 **Rich Formatting**: Beautiful Markdown with badges, tables, and code blocks
- 🔄 **Section Regeneration**: Edit and regenerate specific sections
- 💰 **Free Tier Optimized**: Designed to run completely free on Google Cloud
- ⚡ **Fast Deployment**: One-command deployment to Firebase + Cloud Run

## 🏗️ Project Structure

```
DocFly/
├── 📁 app/                    # Main application
│   ├── app.py                 # Flask application
│   ├── readme_generator.py    # Core README generation logic
│   └── config.yaml           # Configuration settings
├── 📁 templates/             # HTML templates
│   └── index.html            # Main web interface
├── 📁 static/               # Static assets
│   ├── style.css            # Application styles
│   ├── script.js            # Frontend JavaScript
│   └── ...                  # Other assets
├── 📁 deployment/           # Deployment configuration
│   ├── deploy-free-tier.ps1 # Free tier deployment script
│   ├── cloudbuild.yaml      # Cloud Build configuration
│   ├── Dockerfile           # Container configuration
│   └── main.py             # Cloud Run entry point
├── 📁 docs/                 # Documentation
│   └── FREE_TIER_GUIDE.md   # Free tier usage guide
├── 📁 public/              # Firebase hosting public files
│   └── 404.html            # Custom 404 page
├── .env.example             # Environment variables template
├── firebase.json            # Firebase configuration
└── requirements.txt         # Python dependencies
```

## 🚀 Quick Start

### Prerequisites
- Google Cloud account (free tier)
- Docker Desktop
- PowerShell (Windows)

### 1-Command Deployment

```powershell
# Clone and navigate to project
git clone <your-repo-url>
cd DocFly

# Copy and configure environment variables
cp .env.example .env
# Edit .env with your API keys

# Deploy to Firebase + Cloud Run (FREE!)
.\deployment\deploy-free-tier.ps1
```

## 💰 Free Tier Benefits

✅ **$0/month** for typical usage  
✅ **Firebase Hosting**: 10 GB storage, 360 MB/day transfer  
✅ **Cloud Run**: 2M requests/month, 180K vCPU-seconds  
✅ **Cloud Build**: 120 build-minutes/day  
✅ **SSL Certificate**: Automatic and free  
✅ **Custom Domain**: Supported  

Perfect for personal projects, portfolios, and small business tools!

## 🔧 Configuration

### Environment Variables

Create `.env` file with your API keys:

```bash
# GitHub API (for private repos)
GITHUB_TOKEN=your_github_token

# AI Provider (choose one or more)
OPENROUTER_API_KEY=your_openrouter_key      # Recommended - has free models
OPENAI_API_KEY=your_openai_key
ANTHROPIC_API_KEY=your_anthropic_key
GOOGLE_AI_API_KEY=your_google_ai_key

# App Configuration
FLASK_ENV=production
PORT=8080
```

### AI Providers

| Provider | Free Tier | Best For |
|----------|-----------|----------|
| OpenRouter | ✅ Free models available | Getting started |
| OpenAI | ❌ Paid only | High quality |
| Anthropic | ❌ Paid only | Advanced reasoning |
| Google AI | ✅ Gemini free tier | Good balance |

## 📊 Usage & Monitoring

### Check Your Usage
- **Firebase Console**: [console.firebase.google.com](https://console.firebase.google.com)
- **Cloud Run Metrics**: [console.cloud.google.com/run](https://console.cloud.google.com/run)
- **Billing Dashboard**: [console.cloud.google.com/billing](https://console.cloud.google.com/billing)

### Free Tier Limits
- **Requests**: 2M/month (66K/day)
- **Build Time**: 120 minutes/day
- **Storage**: 10 GB Firebase + 0.5 GB Container Registry
- **Transfer**: 1 GB/month egress + 360 MB/day Firebase

## 🛠️ Development

### Local Development
```powershell
# Install dependencies
pip install -r requirements.txt

# Copy environment file
cp .env.example .env

# Run locally
python app.py
```

### Testing
```powershell
# Test with sample repository
curl -X POST http://localhost:5001/api/analyze \
  -H "Content-Type: application/json" \
  -d '{"repo_url": "https://github.com/octocat/Hello-World"}'
```

## 📚 Documentation

- [Free Tier Usage Guide](docs/FREE_TIER_GUIDE.md) - Detailed free tier information
- [API Documentation](#api-endpoints) - REST API reference
- [Deployment Guide](#deployment) - Step-by-step deployment

## 🔀 API Endpoints

### Analyze Repository
```http
POST /api/analyze
Content-Type: application/json

{
  "repo_url": "https://github.com/user/repo",
  "github_token": "optional_token"
}
```

### Generate README
```http
POST /api/generate_full
Content-Type: application/json

{
  "analysis": {...},
  "repo_contents": {...},
  "ai_provider": "openrouter",
  "ai_model": "meta-llama/llama-3.2-3b-instruct:free"
}
```

### Regenerate Section
```http
POST /api/regenerate_section
Content-Type: application/json

{
  "section_heading": "Installation",
  "section_content": "current content...",
  "ai_provider": "openrouter"
}
```

## 🚀 Deployment Options

### Free Tier (Recommended)
```powershell
.\deployment\deploy-free-tier.ps1
```

### Manual Deployment
```powershell
# Build and deploy
gcloud builds submit --config deployment/cloudbuild.yaml .

# Deploy Firebase
firebase deploy --only hosting
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/amazing-feature`
3. Commit changes: `git commit -m 'Add amazing feature'`
4. Push to branch: `git push origin feature/amazing-feature`
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- OpenAI, Anthropic, and Google for AI APIs
- Google Cloud for generous free tier
- Firebase for free hosting
- GitHub for inspiration

## 🆘 Support

- 📖 [Documentation](docs/)
- 🐛 [Issues](https://github.com/your-username/docfly/issues)
- 💬 [Discussions](https://github.com/your-username/docfly/discussions)

---

**Made with ❤️ for developers who love great documentation**

🌟 **Star this repo if it helps you create better READMEs!**
