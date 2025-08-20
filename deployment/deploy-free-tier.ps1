# Free Tier Optimized Firebase + Cloud Run Deployment Script
# Configured to stay within Google Cloud's free tier limits

$ErrorActionPreference = "Stop"

Write-Host "🆓 Starting FREE TIER Firebase + Cloud Run Deployment for DocFly..." -ForegroundColor Green
Write-Host "💡 This deployment is optimized to use only free tier resources!" -ForegroundColor Cyan

# Function to print colored output
function Write-Status {
    param($Message)
    Write-Host "[INFO] $Message" -ForegroundColor Green
}

function Write-Warning {
    param($Message)
    Write-Host "[WARNING] $Message" -ForegroundColor Yellow
}

function Write-Error {
    param($Message)
    Write-Host "[ERROR] $Message" -ForegroundColor Red
}

# Check if required tools are installed
function Test-Dependencies {
    Write-Status "Checking dependencies..."
    
    $dependencies = @("gcloud", "firebase", "docker")
    $missing = @()
    
    foreach ($dep in $dependencies) {
        try {
            $null = Get-Command $dep -ErrorAction Stop
        }
        catch {
            $missing += $dep
        }
    }
    
    if ($missing.Count -gt 0) {
        Write-Error "Missing dependencies: $($missing -join ', ')"
        Write-Error "Please install missing tools first."
        exit 1
    }
    
    Write-Status "All dependencies are installed ✓"
}

# Set up Google Cloud project
function Initialize-GCP {
    Write-Status "Setting up Google Cloud Project..."
    
    # Get current project
    $ProjectId = gcloud config get-value project 2>$null
    
    if ([string]::IsNullOrWhiteSpace($ProjectId)) {
        Write-Error "No Google Cloud project is set. Please run:"
        Write-Error "gcloud config set project YOUR_PROJECT_ID"
        exit 1
    }
    
    Write-Status "Using Google Cloud Project: $ProjectId"
    
    # Check if billing is enabled
    Write-Status "🔍 Checking billing status..."
    $billingAccount = gcloud beta billing projects describe $ProjectId --format="value(billingAccountName)" 2>$null
    
    if ([string]::IsNullOrWhiteSpace($billingAccount)) {
        Write-Warning "⚠️  Billing is not enabled for this project."
        Write-Warning "You need to enable billing to use Cloud Run, but don't worry - it has a generous free tier!"
        Write-Warning "Go to: https://console.cloud.google.com/billing/linkedaccount?project=$ProjectId"
        Write-Warning "After enabling billing, run this script again."
        return $false
    }
    
    Write-Status "✅ Billing is enabled"
    
    # Enable required APIs
    Write-Status "Enabling required Google Cloud APIs..."
    gcloud services enable run.googleapis.com cloudbuild.googleapis.com containerregistry.googleapis.com firebase.googleapis.com --quiet
    
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Failed to enable Google Cloud APIs"
        exit 1
    }
    
    Write-Status "Google Cloud APIs enabled ✓"
    return $ProjectId
}

# Build and deploy to Cloud Run with free tier settings
function Deploy-CloudRun {
    Write-Status "🚀 Building and deploying to Cloud Run (FREE TIER optimized)..."
    
    # Build with Cloud Build (using free tier)
    Write-Status "Building with minimal resources to stay in free tier..."
    gcloud builds submit --config cloudbuild.yaml . --quiet
    
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Cloud Build failed"
        exit 1
    }
    
    Write-Status "Cloud Run deployment completed ✓"
}

# Configure Firebase Hosting
function Deploy-Firebase {
    Write-Status "🔥 Setting up Firebase Hosting (100% FREE)..."
    
    # Check if Firebase is initialized
    if (!(Test-Path ".firebaserc")) {
        Write-Warning "Firebase not initialized. Let's initialize it now..."
        
        # Initialize Firebase automatically
        Write-Status "Setting up Firebase configuration..."
        
        $ProjectId = gcloud config get-value project
        
        # Create .firebaserc
        @"
{
  "projects": {
    "default": "$ProjectId"
  }
}
"@ | Out-File -FilePath ".firebaserc" -Encoding UTF8
        
        Write-Status "Firebase initialized ✓"
    }
    
    # Deploy Firebase Hosting
    firebase deploy --only hosting --force
    
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Firebase deployment failed"
        exit 1
    }
    
    Write-Status "Firebase Hosting deployed ✓"
}

# Set environment variables in Cloud Run
function Set-EnvironmentVariables {
    Write-Status "🔐 Setting environment variables in Cloud Run..."
    
    if (Test-Path ".env") {
        Write-Status "Found .env file. Setting environment variables..."
        
        # Read .env file and build environment variables
        $envVars = @()
        Get-Content ".env" | ForEach-Object {
            $line = $_.Trim()
            if ($line -and !$line.StartsWith("#")) {
                $parts = $line.Split("=", 2)
                if ($parts.Length -eq 2) {
                    $key = $parts[0].Trim()
                    $value = $parts[1].Trim().Trim('"')
                    $envVars += "$key=$value"
                }
            }
        }
        
        if ($envVars.Count -gt 0) {
            $envString = $envVars -join ","
            gcloud run services update docfly-web --region=us-central1 --set-env-vars="$envString" --quiet
            
            if ($LASTEXITCODE -eq 0) {
                Write-Status "Environment variables set ✓"
            }
            else {
                Write-Warning "Failed to set some environment variables"
            }
        }
    }
    else {
        Write-Warning "No .env file found. Please create one based on .env.example"
    }
}

# Main deployment function
function Start-Deployment {
    Write-Status "🎯 Starting FREE TIER deployment process..."
    
    Test-Dependencies
    $ProjectId = Initialize-GCP
    
    if ($ProjectId -eq $false) {
        Write-Error "Cannot continue without billing enabled"
        exit 1
    }
    
    Deploy-CloudRun
    Set-EnvironmentVariables
    Deploy-Firebase
    
    Write-Host ""
    Write-Host "🎉 FREE TIER Deployment completed successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Status "📊 Your app is using FREE TIER resources:"
    Write-Status "• Firebase Hosting: 100% FREE"
    Write-Status "• Cloud Run: FREE tier (2M requests/month)"
    Write-Status "• Cloud Build: FREE tier (120 minutes/day)"
    Write-Status ""
    Write-Status "🌐 Your application is available at:"
    
    # Get Firebase hosting URLs
    Write-Host "   https://$ProjectId.web.app" -ForegroundColor Cyan
    Write-Host "   https://$ProjectId.firebaseapp.com" -ForegroundColor Cyan
    
    # Get Cloud Run URL
    try {
        $CloudRunUrl = gcloud run services describe docfly-web --region=us-central1 --format="value(status.url)" 2>$null
        if ($CloudRunUrl) {
            Write-Host "   Direct Cloud Run URL: $CloudRunUrl" -ForegroundColor Cyan
        }
    }
    catch {
        Write-Warning "Could not retrieve Cloud Run URL"
    }
    
    Write-Host ""
    Write-Status "💰 Expected monthly costs: $0-2 (well within free tier limits)"
    Write-Status "📈 Free tier limits:"
    Write-Status "• Firebase Hosting: 10 GB storage, 360 MB/day transfer"
    Write-Status "• Cloud Run: 2M requests, 180K vCPU-seconds, 360K GiB-seconds"
    Write-Status "• Cloud Build: 120 build-minutes/day"
}

# Run main function
Start-Deployment
