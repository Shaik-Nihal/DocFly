# DocFly - AI GitHub README Generator 🚀

Generate professional GitHub READMEs with AI power - **Deploy FREE on Vercel**

[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https://github.com/yourusername/docfly)
[![Free Hosting](https://img.shields.io/badge/hosting-free-green.svg)](docs/VERCEL_DEPLOYMENT.md)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

## ✨ Features

- 🤖 **AI-Powered**: Generate comprehensive READMEs using multiple AI providers
- 🔄 **Multi-Provider Support**: OpenRouter, OpenAI, Anthropic, Google AI
- 📊 **Smart Analysis**: Analyzes your repository structure and dependencies
- 🎨 **Rich Formatting**: Beautiful Markdown with badges, tables, and code blocks
- 🔄 **Section Regeneration**: Edit and regenerate specific sections
- 💰 **100% Free Hosting**: Deploy on Vercel with zero cost
- ⚡ **Instant Deploy**: One-click deployment from GitHub

## 🚀 Quick Deploy (30 seconds)

### Option 1: One-Click Deploy
[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https://github.com/yourusername/docfly)

### Option 2: Manual Deploy
1. **Fork this repository**
2. **Push to your GitHub**
3. **Connect to Vercel**
4. **Add environment variables**
5. **Deploy!**

[📖 Detailed deployment guide](docs/VERCEL_DEPLOYMENT.md)

## 🏗️ Project Structure

```
DocFly/
├── app.py                   # Main Flask application
├── readme_generator.py      # Core README generation logic
├── config.yaml             # Configuration settings
├── requirements.txt        # Python dependencies
├── vercel.json             # Vercel deployment config
├── Procfile                # Process configuration
├── templates/              # HTML templates
│   └── index.html          # Web interface
├── static/                 # CSS, JavaScript, assets
└── docs/                   # Documentation
    └── VERCEL_DEPLOYMENT.md # Deployment guide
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

##  Configuration

Create `.env` file with your API keys:

```env
# GitHub API (for private repos)
GITHUB_TOKEN=your_github_token

# AI Provider (choose one or more)
OPENROUTER_API_KEY=your_openrouter_key      # Recommended - has free models
OPENAI_API_KEY=your_openai_key
FLASK_ENV=production
```

## � Local Development

```bash
# Install dependencies
pip install -r requirements.txt

# Copy environment file
cp .env.example .env
# Edit .env with your API keys

# Run locally
python app.py
```

Visit: `http://localhost:5001`

## 📚 Documentation

- [Vercel Deployment Guide](docs/VERCEL_DEPLOYMENT.md) - Complete deployment instructions
- [Get API Keys](#api-keys) - Where to get your API keys

## � API Keys

### GitHub Token
- Go to: [GitHub Settings → Tokens](https://github.com/settings/tokens)
- Create new token with `repo` access

### OpenRouter API Key (Recommended)
- Go to: [OpenRouter Keys](https://openrouter.ai/keys)
- Sign up and get free API key
- Has free AI models available

## 🎯 Features

- ✅ **Multiple AI Providers**: OpenRouter, OpenAI, Anthropic
- ✅ **Smart Repository Analysis**
- ✅ **Beautiful Markdown Generation**
- ✅ **Section-by-Section Editing**
- ✅ **Free Hosting on Vercel**
- ✅ **Responsive Web Interface**

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📄 License

MIT License - see [LICENSE](LICENSE) file for details.

---

**⭐ Star this repo if it helps you create better READMEs!**
