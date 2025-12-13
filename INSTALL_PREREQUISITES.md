# 📦 Install Prerequisites for Datamantri

Before you can run Datamantri locally, you need to install Python and Node.js.

---

## 🐍 Step 1: Install Python

### Download Python

1. Go to: **https://www.python.org/downloads/**
2. Click **"Download Python 3.12.x"** (latest version)
3. Run the downloaded installer

### IMPORTANT: During Installation

✅ **CHECK THIS BOX**: "Add Python to PATH" (at the bottom of installer)

![Python installer checkbox for PATH](This is critical!)

Then click "Install Now"

### Verify Installation

After installation, open a **NEW** PowerShell window and run:

```powershell
python --version
```

You should see: `Python 3.12.x` (or similar)

Also check pip:
```powershell
pip --version
```

---

## 📦 Step 2: Install Node.js

### Download Node.js

1. Go to: **https://nodejs.org/**
2. Download the **LTS (Long Term Support)** version
   - Look for the big green button that says "Recommended For Most Users"
   - Should be version 20.x or higher
3. Run the downloaded installer

### Installation

1. Click "Next" through the installer
2. Accept the license agreement
3. Keep default installation location
4. **IMPORTANT**: Make sure "Add to PATH" is checked
5. Click "Install"

### Verify Installation

After installation, open a **NEW** PowerShell window and run:

```powershell
node --version
```

You should see: `v20.x.x` (or similar)

Also check npm:
```powershell
npm --version
```

You should see: `10.x.x` (or similar)

---

## ✅ After Installing Both

Once both are installed:

1. **Close ALL PowerShell/terminal windows**
2. **Open a NEW PowerShell window**
3. Run these commands to verify:

```powershell
python --version
node --version
npm --version
git --version
```

All four should show version numbers!

---

## 🚀 Next Steps

Once Python and Node.js are installed, come back and let me know!

I'll then help you:
1. Set up the Python virtual environment
2. Install backend dependencies
3. Set up the database
4. Install frontend dependencies
5. Start both servers
6. Test the password reset flow

---

## 📝 Quick Links

- **Python Download**: https://www.python.org/downloads/
- **Node.js Download**: https://nodejs.org/
- **Troubleshooting**: https://www.python.org/about/gettingstarted/

---

## 💡 Tips

1. **Always install Python first**, then Node.js
2. **Always check "Add to PATH"** during installation
3. **Close and reopen** terminal after installation
4. **Run as Administrator** if you get permission errors
5. **Restart your computer** if PATH doesn't update

---

## ⚡ Quick Install Commands (Alternative)

If you have **Windows Package Manager (winget)**, you can install via command line:

```powershell
# Install Python
winget install Python.Python.3.12

# Install Node.js
winget install OpenJS.NodeJS.LTS

# Restart terminal after installation
```

---

## ❓ Common Issues

### Issue: "Python not found" after installation

**Solution:**
1. Search for "Environment Variables" in Windows
2. Click "Environment Variables"
3. Under "System Variables", find "Path"
4. Click "Edit"
5. Add these entries (adjust version numbers):
   - `C:\Users\johna\AppData\Local\Programs\Python\Python312\`
   - `C:\Users\johna\AppData\Local\Programs\Python\Python312\Scripts\`
6. Click OK and restart terminal

### Issue: "node not found" after installation

**Solution:**
1. Same as above, but add:
   - `C:\Program Files\nodejs\`
2. Restart terminal

### Issue: Permission denied during installation

**Solution:**
- Right-click the installer
- Choose "Run as administrator"

---

Let me know once you've installed Python and Node.js, and I'll help you set up the rest! 🎉

