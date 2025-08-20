# 📁 Project Structure

```
DocFly/ (Free Tier Optimized)
├── 🔧 Core Application
│   ├── app.py                 # Main Flask application
│   ├── readme_generator.py    # README generation logic
│   ├── config.yaml           # App configuration
│   └── requirements.txt      # Python dependencies
│
├── 🌐 Web Interface
│   ├── templates/
│   │   └── index.html        # Main web interface
│   └── static/
│       ├── style.css         # App styling
│       ├── script.js         # Frontend logic
│       └── ...               # Other assets
│
├── 🚀 Deployment (Free Tier)
│   ├── deploy-free-tier.ps1  # One-command deployment
│   ├── cloudbuild.yaml       # Cloud Build config
│   ├── Dockerfile           # Container setup
│   └── main.py              # Cloud Run entry point
│
├── 🔥 Firebase Configuration
│   ├── firebase.json         # Firebase hosting config
│   ├── .firebaserc          # Firebase project config
│   └── public/              # Static hosting files
│       └── 404.html         # Custom 404 page
│
├── 📚 Documentation
│   ├── docs/
│   │   ├── FREE_TIER_GUIDE.md    # Free tier usage guide
│   │   └── DEPLOYMENT_GUIDE.md   # Quick deployment guide
│   └── README.md            # Main project documentation
│
├── ⚙️ Configuration
│   ├── .env                 # Environment variables (your keys)
│   ├── .env.example         # Environment template
│   ├── .dockerignore        # Docker ignore rules
│   └── .firebaserc          # Firebase project settings
│
└── 🤖 CI/CD (Optional)
    └── .github/
        └── workflows/
            └── deploy.yml    # GitHub Actions deployment
```

## 🎯 Key Files Explained

### Essential Files
- **`app.py`** - Your main Flask application
- **`deploy-free-tier.ps1`** - One-command deployment to Firebase
- **`.env`** - Your API keys (create from `.env.example`)
- **`firebase.json`** - Routes web traffic to your Cloud Run app

### Deployment Files
- **`Dockerfile`** - Creates container for Cloud Run
- **`cloudbuild.yaml`** - Builds and deploys automatically
- **`main.py`** - Entry point for Cloud Run (handles PORT env var)

### Documentation
- **`docs/FREE_TIER_GUIDE.md`** - Everything about staying free
- **`docs/DEPLOYMENT_GUIDE.md`** - Step-by-step deployment
- **`README.md`** - Main project overview

## 🧹 Cleaned Up Structure

**Removed unnecessary files:**
- ❌ Multiple deployment scripts (kept only free tier)
- ❌ Node.js dependencies (using Python only) 
- ❌ Old documentation files
- ❌ Redundant configuration files

**Organized into logical folders:**
- ✅ `/deployment/` - All deployment related files
- ✅ `/docs/` - All documentation
- ✅ Clean root directory with only essential files

## 🚀 Quick Start

```powershell
# 1. Configure environment
Copy-Item .env.example .env
notepad .env  # Add your API keys

# 2. Deploy (that's it!)
.\deployment\deploy-free-tier.ps1
```

Your app will be live at `https://your-project-id.web.app` 🎉
