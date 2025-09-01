# Setup GitHub Connection
Set-Location "D:\Internship\AUTO_GRADE BOT"
Write-Host "Setting up GitHub connection..." -ForegroundColor Green

Write-Host "`n1. Initializing git repository..." -ForegroundColor Yellow
git init

Write-Host "`n2. Adding remote origin..." -ForegroundColor Yellow
git remote add origin https://github.com/AnshGajera/AUTOMATED-GRADING-BOT.git

Write-Host "`n3. Checking status..." -ForegroundColor Yellow
git status

Write-Host "`n4. Adding all files (excluding .env)..." -ForegroundColor Yellow
git add .

Write-Host "`n5. Checking what's staged..." -ForegroundColor Yellow
git status

Write-Host "`n6. Committing files..." -ForegroundColor Yellow
git commit -m "Initial commit: AI Assignment Grading Bot with deployment configs"

Write-Host "`n7. Setting up main branch..." -ForegroundColor Yellow
git branch -M main

Write-Host "`n8. Pushing to GitHub..." -ForegroundColor Yellow
git push -u origin main

Write-Host "`n✅ Repository connected and pushed to GitHub!" -ForegroundColor Green
Write-Host "🌐 Your code is now at: https://github.com/AnshGajera/AUTOMATED-GRADING-BOT" -ForegroundColor Cyan

Write-Host "`nNext steps:" -ForegroundColor Yellow
Write-Host "1. Go to https://share.streamlit.io" -ForegroundColor White
Write-Host "2. Connect your GitHub repository" -ForegroundColor White
Write-Host "3. Set GEMINI_API_KEY environment variable" -ForegroundColor White
Write-Host "4. Deploy your app!" -ForegroundColor White

Read-Host "`nPress Enter to continue"
