# 🆓 Free Tier Usage Guide for DocFly

## Free Tier Limits & Usage

### Firebase Hosting (100% Free)
✅ **Storage**: 10 GB (Your app ~50 MB)  
✅ **Transfer**: 360 MB/day (Should handle 1000+ visits/day)  
✅ **Custom domains**: Free  
✅ **SSL certificates**: Free  

### Cloud Run (Generous Free Tier)
✅ **Requests**: 2,000,000/month (66,666/day)  
✅ **CPU time**: 180,000 vCPU-seconds/month  
✅ **Memory**: 360,000 GiB-seconds/month  
✅ **Network**: 1 GiB egress/month  

**Your configuration**:
- Memory: 512 MB (optimized)
- CPU: 1 vCPU
- Max instances: 5 (cost control)
- Min instances: 0 (no idle costs)

### Cloud Build (Free Tier)
✅ **Build time**: 120 minutes/day  
✅ **Your usage**: ~2-5 minutes per build  

## 💰 Estimated Costs

### Typical Monthly Usage:
- **0-1,000 visitors/month**: $0
- **1,000-10,000 visitors/month**: $0-2
- **10,000+ visitors/month**: $2-10

### What Triggers Costs:
1. **Cloud Run**: Only after 2M requests/month
2. **Container Registry**: Storage after 0.5 GB
3. **Cloud Build**: After 120 minutes/day

## 📊 Monitor Your Usage

### Check Firebase Usage:
```bash
firebase projects:list
```
Go to: https://console.firebase.google.com/project/docfly-19204/usage

### Check Cloud Run Usage:
```bash
gcloud run services describe docfly-web --region=us-central1
```
Go to: https://console.cloud.google.com/run/detail/us-central1/docfly-web

### Check Overall GCP Usage:
Go to: https://console.cloud.google.com/billing/reports

## 🔧 Stay Within Free Limits

### 1. Optimize Images and Assets
- Keep static files small
- Use compressed images
- Minimize CSS/JS files

### 2. Cache Settings
Your `firebase.json` already includes caching headers:
```json
"headers": [
  {
    "source": "/static/**",
    "headers": [
      {
        "key": "Cache-Control",
        "value": "public, max-age=31536000"
      }
    ]
  }
]
```

### 3. AI API Usage
- Use OpenRouter's free models when possible
- Implement request caching (already done)
- Set reasonable rate limits

## 🚨 Usage Alerts

Set up billing alerts to stay informed:

1. Go to: https://console.cloud.google.com/billing/budgets
2. Create budget alert at $1, $5, $10
3. Get email notifications before costs occur

## 🔄 If You Exceed Free Limits

### Cloud Run (after 2M requests/month):
- Cost: ~$0.40 per additional 1M requests
- Memory: ~$0.0000025 per GiB-second
- CPU: ~$0.000024 per vCPU-second

### Solutions:
1. Upgrade to paid tier (still very cheap)
2. Optimize request patterns
3. Implement better caching
4. Use CDN for static assets

## 📈 Scaling Strategy

### Phase 1: Free Tier (0-2M requests/month)
- Current setup is perfect
- $0/month

### Phase 2: Low Cost ($0-10/month)
- Increase max instances to 10
- Add Cloud CDN
- Use Firestore for caching

### Phase 3: Production ($10-50/month)
- Custom domain
- Advanced monitoring
- Backup strategies
- Performance optimization

## 🛡️ Cost Protection

Your deployment script includes these protections:
- `--max-instances 5` (prevents runaway scaling)
- `--min-instances 0` (no idle costs)
- `--memory 512Mi` (efficient memory usage)
- `--concurrency 80` (efficient request handling)

## 📱 Free Tier Perfect For:

✅ Personal projects  
✅ Portfolio websites  
✅ Small business tools  
✅ Prototypes and demos  
✅ Low-traffic applications  
✅ Development and testing  

Your DocFly README generator is perfect for the free tier!
