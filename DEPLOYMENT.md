# AI Assignment Grading Bot - Deployment Guide

## 🚀 Deployment Options

Choose the platform that best fits your needs:

### 1. Streamlit Cloud (Recommended - Free)
**Best for:** Simple deployment, free hosting, automatic updates from GitHub

**Steps:**
1. Push your code to GitHub (exclude `.env` file)
2. Go to [share.streamlit.io](https://share.streamlit.io)
3. Connect your GitHub repository
4. Set environment variable: `GEMINI_API_KEY`
5. Deploy!

**Required files:** ✅ Already created
- `requirements.txt`
- `.streamlit/config.toml`
- `.gitignore`

### 2. Railway (Easy - $5/month)
**Best for:** Simple deployment with more control, automatic scaling

**Steps:**
1. Install Railway CLI: `npm install -g @railway/cli`
2. Login: `railway login`
3. Deploy: `railway link` then `railway up`
4. Set environment variable in Railway dashboard: `GEMINI_API_KEY`

**Required files:** ✅ Already created
- `railway.toml`
- `requirements.txt`

### 3. Render (Free tier available)
**Best for:** Professional deployment, good free tier

**Steps:**
1. Connect your GitHub repository to Render
2. Create a new Web Service
3. Set build command: `./build.sh`
4. Set start command: `streamlit run app.py --server.port $PORT --server.address 0.0.0.0`
5. Set environment variable: `GEMINI_API_KEY`

**Required files:** ✅ Already created
- `build.sh`
- `requirements.txt`

### 4. Docker (Self-hosted)
**Best for:** Local deployment, full control, on-premises

**Steps:**
```bash
# Build the image
docker build -t ai-grader .

# Run with environment variable
docker run -p 8501:8501 -e GEMINI_API_KEY=your_key_here ai-grader

# Or use docker-compose
docker-compose up
```

**Required files:** ✅ Already created
- `Dockerfile`
- `docker-compose.yml`

## 📋 Pre-deployment Checklist

- [ ] Code pushed to GitHub repository
- [ ] `.env` file excluded from git (✅ in `.gitignore`)
- [ ] Environment variables configured on platform
- [ ] Requirements file updated (✅ `requirements.txt`)
- [ ] App tested locally (✅ working)

## 🔐 Environment Variables

For all platforms, set this environment variable:
```
GEMINI_API_KEY=your_gemini_api_key_here
```

**⚠️ Security:** Never commit your actual API key to GitHub. Use platform environment variable settings.

## 🌐 Quick Deploy Commands

### Streamlit Cloud
```bash
# 1. Push to GitHub
git add .
git commit -m "Deploy AI Assignment Grader"
git push origin main

# 2. Go to share.streamlit.io and connect repo
```

### Railway
```bash
# 1. Install CLI and login
npm install -g @railway/cli
railway login

# 2. Deploy
railway link
railway up
```

### Docker
```bash
# Quick start
docker build -t ai-grader .
docker run -p 8501:8501 -e GEMINI_API_KEY=your_key ai-grader
```

## 📊 Estimated Costs

| Platform | Free Tier | Paid Plans |
|----------|-----------|------------|
| Streamlit Cloud | ✅ Unlimited public apps | - |
| Railway | 500 hours/month | $5/month |
| Render | 750 hours/month | $7/month |
| Docker (VPS) | - | $5-20/month |

## 🔍 Post-deployment

After deployment, your app will be available at:
- **Streamlit Cloud:** `https://your-app-name.streamlit.app`
- **Railway:** `https://your-app-name.railway.app`
- **Render:** `https://your-app-name.onrender.com`
- **Docker:** `http://localhost:8501` or your server IP

## 🚨 Troubleshooting

**Common issues:**
1. **Build fails:** Check `requirements.txt` format
2. **Import errors:** Ensure all dependencies in requirements
3. **Environment variables:** Double-check variable names and values
4. **Port issues:** Most platforms auto-assign ports; use `$PORT` in commands

**Need help?** Check the specific platform documentation or reach out!
