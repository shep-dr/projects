#!/bin/bash

# MailPriority Setup Script

echo "🚀 Setting up MailPriority..."

# Check Node.js
if ! command -v node &> /dev/null; then
    echo "❌ Node.js not found. Please install Node.js 16+ from https://nodejs.org"
    exit 1
fi

# Check Python
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 not found. Please install Python 3.8+ from https://python.org"
    exit 1
fi

# Install Node dependencies
echo "📦 Installing Node.js dependencies..."
npm install

# Check if Python venv exists, if not create it
if [ ! -d "venv" ]; then
    echo "🐍 Creating Python virtual environment..."
    python3 -m venv venv
fi

# Activate venv
source venv/bin/activate

# Install Python dependencies
echo "📦 Installing Python dependencies..."
pip install flask flask-cors

# Create desktop launcher
echo "🖥️  Creating desktop launcher..."
chmod +x scripts/create-desktop-launcher.sh
bash scripts/create-desktop-launcher.sh

echo ""
echo "✅ Setup complete!"
echo ""
echo "🖱️  Desktop icons created! You can now:"
echo "  • Double-click MailPriority.app on your Desktop"
echo "  • Or double-click MailPriority.command"
echo ""
echo "The app will automatically start the Python backend and Electron UI."
echo "Make sure macOS Mail app is running for email access."
