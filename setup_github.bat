@echo off
echo Setting up GitHub connection...
echo Current directory: %CD%

echo.
echo 1. Initializing git repository...
git init

echo.
echo 2. Adding remote origin...
git remote add origin https://github.com/AnshGajera/AUTOMATED-GRADING-BOT.git

echo.
echo 3. Checking status...
git status

echo.
echo 4. Adding all files (excluding .env)...
git add .

echo.
echo 5. Checking what's staged...
git status

echo.
echo 6. Committing files...
git commit -m "Initial commit: AI Assignment Grading Bot with deployment configs"

echo.
echo 7. Setting up main branch...
git branch -M main

echo.
echo 8. Pushing to GitHub...
git push -u origin main

echo.
echo ✅ Repository connected and pushed to GitHub!
echo 🌐 Your code is now at: https://github.com/AnshGajera/AUTOMATED-GRADING-BOT
echo.
echo Next steps:
echo 1. Go to https://share.streamlit.io
echo 2. Connect your GitHub repository
echo 3. Set GEMINI_API_KEY environment variable
echo 4. Deploy your app!
echo.
pause
