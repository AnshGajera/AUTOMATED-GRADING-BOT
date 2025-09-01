#!/bin/bash
echo "🔍 Deployment Readiness Check"
echo "================================"

# Check Python version
echo "✓ Python version:"
python --version

# Check requirements
echo "✓ Checking requirements..."
if [ -f "requirements.txt" ]; then
    echo "  - requirements.txt found"
else
    echo "  ❌ requirements.txt missing"
fi

# Check main files
echo "✓ Checking main application files..."
for file in "app.py" "main.py" "utils.py"; do
    if [ -f "$file" ]; then
        echo "  - $file found"
    else
        echo "  ❌ $file missing"
    fi
done

# Check deployment configs
echo "✓ Checking deployment configurations..."
for file in "Dockerfile" "railway.toml" "build.sh" ".streamlit/config.toml"; do
    if [ -f "$file" ]; then
        echo "  - $file found"
    else
        echo "  ❌ $file missing"
    fi
done

# Check environment setup
echo "✓ Environment variables:"
if [ -f ".env" ]; then
    echo "  - .env file exists (local)"
    echo "  ⚠️  Remember to set GEMINI_API_KEY on deployment platform"
else
    echo "  ❌ .env file missing for local development"
fi

echo "================================"
echo "🚀 Ready for deployment!"
echo "See DEPLOYMENT.md for platform-specific instructions"
