# Kaggle CLI Setup Guide

This guide will help you install and configure Kaggle CLI on your Linux system.

## 🚀 Quick Installation

Run the installation script:

```bash
./install_kaggle.sh
```

**Note:** The script automatically detects if you're in a virtual environment and adjusts the installation accordingly.

## 📋 Manual Installation Steps

If you prefer to install manually:

### 1. Install Kaggle CLI

**If you're in a virtual environment:**
```bash
pip3 install kaggle
```

**If you're NOT in a virtual environment:**
```bash
pip3 install --user kaggle
```

### 2. Create Kaggle Directory
```bash
mkdir -p ~/.kaggle
chmod 700 ~/.kaggle
```

### 3. Add to PATH
Add this line to your `~/.bashrc`, `~/.zshrc`, or `~/.profile`:
```bash
export PATH="$PATH:$HOME/.local/bin"
```

Then reload your shell:
```bash
source ~/.bashrc  # or source ~/.zshrc
```

## 🔑 API Credentials Setup

### 1. Get Your API Token
- Go to [Kaggle Settings](https://www.kaggle.com/settings/account)
- Scroll to the "API" section
- Click "Create New API Token"
- Download the `kaggle.json` file

### 2. Place Credentials
```bash
# Move kaggle.json to the .kaggle directory
mv ~/Downloads/kaggle.json ~/.kaggle/

# Set proper permissions (IMPORTANT!)
chmod 600 ~/.kaggle/kaggle.json
```

## 🧪 Test Installation

Test if everything is working:

```bash
# Check version
kaggle --version

# List datasets (this should work without sudo)
kaggle datasets list
```

## 📚 Common Commands

### Datasets
```bash
# List datasets
kaggle datasets list

# Search datasets
kaggle datasets list --search "food freshness"

# Download dataset
kaggle datasets download -d username/dataset-name
```

### Competitions
```bash
# List competitions
kaggle competitions list

# Download competition files
kaggle competitions download -c competition-name
```

## 🔧 Troubleshooting

### Permission Issues
If you get permission errors:
```bash
chmod 600 ~/.kaggle/kaggle.json
chmod 700 ~/.kaggle
```

### PATH Issues
If `kaggle` command is not found:
```bash
export PATH="$PATH:$HOME/.local/bin"
```

### API Errors
- Verify your `kaggle.json` is in `~/.kaggle/`
- Check file permissions: `ls -la ~/.kaggle/`
- Ensure your API token is valid and not expired

## 📁 File Structure

After installation, you should have:
```
~/
├── .kaggle/
│   └── kaggle.json          # Your API credentials
├── .local/
│   └── bin/
│       └── kaggle           # Kaggle CLI executable
└── .bashrc                  # Shell configuration (updated)
```

## 🎯 For Your Food Freshness Project

Once Kaggle CLI is set up, you can:

1. **Search for relevant datasets:**
   ```bash
   kaggle datasets list --search "food spoilage"
   kaggle datasets list --search "freshness detection"
   ```

2. **Download datasets for training:**
   ```bash
   kaggle datasets download -d username/dataset-name
   ```

3. **Explore food-related competitions:**
   ```bash
   kaggle competitions list --search "food"
   ```

## 🚨 Security Notes

- Never commit `kaggle.json` to version control
- Keep your API token secure
- Use `chmod 600` for the credentials file
- The `~/.kaggle` directory should have `chmod 700`

---

**Need help?** Check the [Kaggle CLI documentation](https://github.com/Kaggle/kaggle-api) or run `kaggle --help`
