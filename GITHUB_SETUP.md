# 🔗 GitHub Connection Guide

## Manual Setup Steps

Since you want to connect to: `https://github.com/AnshGajera/AUTOMATED-GRADING-BOT.git`

### Option 1: Command Line (Recommended)

Open **Command Prompt** or **PowerShell** in your project directory and run these commands one by one:

```cmd
cd /d "D:\Internship\AUTO_GRADE BOT"

git init

git remote add origin https://github.com/AnshGajera/AUTOMATED-GRADING-BOT.git

git add .

git status

git commit -m "Initial commit: AI Assignment Grading Bot with deployment configs"

git branch -M main

git push -u origin main
```

### Option 2: Using Scripts

**Windows Batch:**
```cmd
setup_github.bat
```

**PowerShell:**
```powershell
.\setup_github.ps1
```

### Option 3: VS Code Git Integration

1. **Open Source Control** (Ctrl+Shift+G)
2. **Initialize Repository** (if not already done)
3. **Stage all changes** (+ button)
4. **Commit** with message: "Initial commit: AI Assignment Grading Bot"
5. **Add Remote Repository:**
   - Open Command Palette (Ctrl+Shift+P)
   - Type "Git: Add Remote"
   - Enter: `https://github.com/AnshGajera/AUTOMATED-GRADING-BOT.git`
   - Name it: `origin`
6. **Push to GitHub** (... menu → Push)

## ⚠️ Important: Security Check

Before pushing, verify `.env` is excluded:

```cmd
git status
```

You should see:
- ✅ `app.py`, `main.py`, `utils.py` - staged
- ✅ `requirements.txt` - staged  
- ✅ Deployment files (`Dockerfile`, etc.) - staged
- ❌ `.env` - NOT listed (excluded by `.gitignore`)

## 🚀 After Pushing to GitHub

1. **Verify Upload:** Go to https://github.com/AnshGajera/AUTOMATED-GRADING-BOT
2. **Deploy to Streamlit:**
   - Visit https://share.streamlit.io
   - Click "New app"
   - Connect your GitHub repository
   - Set repository: `AnshGajera/AUTOMATED-GRADING-BOT`
   - Set main file: `app.py`
   - **IMPORTANT:** Add environment variable:
     ```
     GEMINI_API_KEY = your_actual_api_key_here
     ```
   - Click "Deploy!"

## 🎯 Expected Result

- ✅ Code pushed to GitHub
- ✅ Ready for Streamlit Cloud deployment
- ✅ All deployment configs included
- ✅ Security best practices followed

## 🔧 Troubleshooting

**Git not found?**
- Install Git: https://git-scm.com/download/win

**Permission denied?**
- Set up GitHub authentication: https://docs.github.com/en/get-started/quickstart/set-up-git

**Repository already exists?**
- The remote repo might have content. Try:
```cmd
git pull origin main --allow-unrelated-histories
git push origin main
```

## 📞 Need Help?

If you encounter issues:
1. Check git installation: `git --version`
2. Check GitHub authentication
3. Use VS Code's built-in Git tools
4. Or manually upload files via GitHub web interface

Your deployment-ready AI Assignment Grading Bot is waiting to go live! 🚀
