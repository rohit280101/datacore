# 🚀 START HERE - Local Deployment Checklist

## Your Current Status: ⚠️ Need Prerequisites

You're trying to test the **password reset fix** locally. Here's what you need to do:

---

## 📋 STEP-BY-STEP CHECKLIST

### ✅ Phase 1: Install Software (DO THIS FIRST)

- [ ] **1. Install Python 3.12**
  - Download: https://www.python.org/downloads/
  - ⚠️ IMPORTANT: Check "Add Python to PATH" during installation
  - Verify: Run `python --version` in NEW terminal

- [ ] **2. Install Node.js (LTS)**
  - Download: https://nodejs.org/
  - Choose the LTS version (v20.x)
  - Verify: Run `node --version` in NEW terminal

- [ ] **3. Verify Git is installed**
  - You already have this! ✅
  - Verify: Run `git --version`

📖 **Detailed instructions**: See `INSTALL_PREREQUISITES.md`

---

### ✅ Phase 2: Setup Backend (After Phase 1)

- [ ] **4. Create Python virtual environment**
  ```powershell
  cd "C:\Users\johna\OneDrive\Desktop\Data Mantri\backend"
  python -m venv venv
  .\venv\Scripts\Activate.ps1
  ```

- [ ] **5. Install Python packages**
  ```powershell
  pip install -r requirements.txt
  ```

- [ ] **6. Create .env file**
  - Copy `.env.example` to `.env`
  - Or use the template in `LOCAL_DEPLOYMENT_GUIDE.md`

- [ ] **7. Initialize database**
  ```powershell
  python
  >>> from app_simple import app, db
  >>> with app.app_context():
  ...     db.create_all()
  >>> exit()
  ```

- [ ] **8. Start backend server**
  ```powershell
  python app_simple.py
  ```
  - Should see: "Running on http://127.0.0.1:5001"
  - Keep this terminal open!

📖 **Detailed instructions**: See `LOCAL_DEPLOYMENT_GUIDE.md`

---

### ✅ Phase 3: Setup Frontend (After Phase 2)

- [ ] **9. Open NEW terminal, go to frontend**
  ```powershell
  cd "C:\Users\johna\OneDrive\Desktop\Data Mantri\frontend"
  ```

- [ ] **10. Install Node packages**
  ```powershell
  npm install
  ```
  - This takes 2-5 minutes

- [ ] **11. Create .env.local file**
  - See template in `LOCAL_DEPLOYMENT_GUIDE.md`
  - Key setting: `VITE_API_URL=` (leave empty for local)

- [ ] **12. Start frontend server**
  ```powershell
  npm run dev
  ```
  - Should see: "Local: http://localhost:5173/"
  - Keep this terminal open!

📖 **Detailed instructions**: See `LOCAL_DEPLOYMENT_GUIDE.md`

---

### ✅ Phase 4: Test Password Reset

- [ ] **13. Open browser**
  - Go to: http://localhost:5173
  - Should see Datamantri landing page

- [ ] **14. Login or create admin user**
  - See `LOCAL_DEPLOYMENT_GUIDE.md` for creating first user via Python

- [ ] **15. Create new super admin user**
  - Go to Access Management
  - Add new user with temporary password
  - Example: `newadmin@test.com` / `TempPass123!@#`

- [ ] **16. Test password reset flow**
  - Logout
  - Login with new user
  - Should auto-redirect to reset password page
  - Enter new password (must meet all requirements)
  - Submit
  - Should redirect to dashboard ✅

- [ ] **17. Test direct URL access (THE FIX!)**
  - Go directly to: http://localhost:5173/reset-password
  - Should show reset password page (no 403!) ✅
  - Press F5 to refresh
  - Should stay on the page ✅

📖 **Detailed instructions**: See `LOCAL_DEPLOYMENT_GUIDE.md`

---

## 📚 Documentation Files Created

| File | Purpose |
|------|---------|
| `INSTALL_PREREQUISITES.md` | How to install Python & Node.js |
| `LOCAL_DEPLOYMENT_GUIDE.md` | Complete local setup guide |
| `DEPLOYMENT_FIX.md` | Production deployment guide |
| `QUICK_FIX_SUMMARY.md` | Problem summary & quick fix |
| `START_HERE.md` | This file - your checklist |

---

## 🎯 Your Next Action

### Right Now:

1. **Install Python** from https://www.python.org/downloads/
   - ⚠️ Check "Add Python to PATH"!
2. **Install Node.js** from https://nodejs.org/
   - Choose LTS version
3. **Close and reopen** ALL terminal windows
4. **Come back and tell me**: "Python and Node.js installed!"

Then I'll help you with the next steps! 🚀

---

## ⏱️ Time Estimates

- Installing Python: ~5 minutes
- Installing Node.js: ~5 minutes
- Backend setup: ~10 minutes
- Frontend setup: ~5 minutes
- Testing: ~10 minutes

**Total: ~35 minutes**

---

## 💡 Quick Tips

1. ✅ You already have **Git** installed
2. ✅ I've already **fixed the code** (added SPA routing configs)
3. ⚠️ You just need to install Python & Node.js
4. 📖 Follow the checklist in order
5. 🐛 If you get stuck, check the detailed guides

---

## ❓ Questions?

Just let me know:
- Which step you're on
- Any errors you see
- What's not working

I'm here to help! 🎉

---

## 🎯 Remember The Goal

We're fixing the **403 Forbidden error** when users try to reset their password.

**The fix**: Added SPA routing configuration files so the server serves `index.html` for all routes.

**Testing locally**: Makes sure it works before deploying to production!

