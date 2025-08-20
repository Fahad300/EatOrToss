#!/bin/bash

# Kaggle CLI Installation Script for Linux
# This script installs Kaggle CLI and sets up the environment

set -e  # Exit on any error

echo "🚀 Installing Kaggle CLI..."

# Check if Python3 and pip3 are available
if ! command -v python3 &> /dev/null; then
    echo "❌ Python3 is not installed. Please install Python3 first."
    exit 1
fi

if ! command -v pip3 &> /dev/null; then
    echo "❌ pip3 is not installed. Please install pip3 first."
    exit 1
fi

# Check if we're in a virtual environment
if [[ "$VIRTUAL_ENV" != "" ]]; then
    echo "🐍 Virtual environment detected: $VIRTUAL_ENV"
    echo "📦 Installing Kaggle CLI in virtual environment..."
    pip3 install kaggle
    LOCAL_BIN="$VIRTUAL_ENV/bin"
else
    echo "📦 Installing Kaggle CLI for current user..."
    pip3 install --user kaggle
    LOCAL_BIN="$HOME/.local/bin"
fi

# Get the user's home directory
USER_HOME=$(eval echo ~$USER)

# Create .kaggle directory if it doesn't exist
KAGGLE_DIR="$USER_HOME/.kaggle"
if [ ! -d "$KAGGLE_DIR" ]; then
    echo "📁 Creating ~/.kaggle directory..."
    mkdir -p "$KAGGLE_DIR"
    chmod 700 "$KAGGLE_DIR"
else
    echo "✅ ~/.kaggle directory already exists"
fi

# Add local bin to PATH if not already there (only if not in venv)
if [[ "$VIRTUAL_ENV" == "" ]] && [[ ":$PATH:" != *":$LOCAL_BIN:"* ]]; then
    echo "🔧 Adding $LOCAL_BIN to PATH..."
    
    # Check which shell configuration file to use
    if [ -f "$USER_HOME/.bashrc" ]; then
        SHELL_RC="$USER_HOME/.bashrc"
    elif [ -f "$USER_HOME/.zshrc" ]; then
        SHELL_RC="$USER_HOME/.zshrc"
    elif [ -f "$USER_HOME/.profile" ]; then
        SHELL_RC="$USER_HOME/.profile"
    else
        SHELL_RC="$USER_HOME/.bashrc"
        touch "$SHELL_RC"
    fi
    
    # Add PATH export if not already present
    if ! grep -q "$LOCAL_BIN" "$SHELL_RC"; then
        echo "" >> "$SHELL_RC"
        echo "# Kaggle CLI PATH" >> "$SHELL_RC"
        echo "export PATH=\"\$PATH:$LOCAL_BIN\"" >> "$SHELL_RC"
        echo "✅ Added PATH export to $SHELL_RC"
    else
        echo "✅ PATH export already exists in $SHELL_RC"
    fi
    
    # Export PATH for current session
    export PATH="$PATH:$LOCAL_BIN"
fi

# Check if kaggle command is accessible
if command -v kaggle &> /dev/null; then
    echo "✅ Kaggle CLI is accessible"
else
    if [[ "$VIRTUAL_ENV" != "" ]]; then
        echo "⚠️  Kaggle CLI installed in virtual environment but not in PATH."
        echo "   The kaggle command should be available when the venv is activated."
    else
        echo "⚠️  Kaggle CLI installed but not in PATH. Please restart your terminal or run:"
        echo "   export PATH=\"\$PATH:$LOCAL_BIN\""
    fi
fi

# Test kaggle command
echo "🧪 Testing Kaggle CLI..."
if kaggle --version &> /dev/null; then
    echo "✅ Kaggle CLI is working!"
    echo ""
    echo "📋 Next steps:"
    echo "1. Get your Kaggle API credentials from: https://www.kaggle.com/settings/account"
    echo "2. Download kaggle.json and place it in ~/.kaggle/"
    echo "3. Set permissions: chmod 600 ~/.kaggle/kaggle.json"
    echo "4. Test with: kaggle datasets list"
    echo ""
    echo "🔑 To get API credentials:"
    echo "   - Go to https://www.kaggle.com/settings/account"
    echo "   - Scroll to 'API' section"
    echo "   - Click 'Create New API Token'"
    echo "   - Download kaggle.json file"
    echo ""
    echo "📁 Place kaggle.json in: $KAGGLE_DIR/"
else
    echo "❌ Kaggle CLI test failed. Please check the installation."
    exit 1
fi

echo "🎉 Kaggle CLI installation completed!"
