# 🚀 Local Deployment Guide - Testing Datamantri Locally

## Overview
This guide will help you run both the backend (Flask) and frontend (React) locally to test the password reset functionality.

---

## 📋 Prerequisites

### Check if you have these installed:

```bash
# Check Python
python --version
# Should be Python 3.8 or higher

# Check Node.js
node --version
# Should be v16 or higher

# Check npm
npm --version
```

If missing:
- **Python**: Download from https://www.python.org/downloads/
- **Node.js & npm**: Download from https://nodejs.org/

---

## 🔧 STEP 1: Setup Backend (Flask API)

### 1. Navigate to backend folder
```bash
cd "C:\Users\johna\OneDrive\Desktop\Data Mantri\backend"
```

### 2. Create Python virtual environment (if not exists)
```bash
# Create virtual environment
python -m venv venv

# Activate it (Windows PowerShell)
.\venv\Scripts\Activate.ps1

# If you get an error about execution policy, run:
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
# Then try activating again
```

### 3. Install Python dependencies
```bash
pip install -r requirements.txt
```

### 4. Setup environment variables

Create a `.env` file in the backend folder:

**File: `backend/.env`**
```env
# Flask Configuration
FLASK_APP=app_simple.py
FLASK_ENV=development
SECRET_KEY=dev-secret-key-FIXED-DO-NOT-USE-IN-PRODUCTION-12345

# Database Configuration
DB_TYPE=sqlite
DB_NAME=dataviz.db

# For PostgreSQL (if you want to use it instead):
# DB_TYPE=postgresql
# DB_HOST=localhost
# DB_PORT=5432
# DB_USERNAME=your_username
# DB_PASSWORD=your_password
# DB_NAME=datamantri

# Email Configuration (optional for testing)
MAIL_SERVER=smtp.gmail.com
MAIL_PORT=587
MAIL_USE_TLS=True
MAIL_USERNAME=your_email@gmail.com
MAIL_PASSWORD=your_app_password
MAIL_DEFAULT_SENDER=noreply@datamantri.com

# JWT Configuration
JWT_SECRET_KEY=your-jwt-secret-key-change-in-production

# Session Configuration
SESSION_SECURE=False
SESSION_COOKIE_DOMAIN=localhost
```

### 5. Initialize database
```bash
# Run Python in the backend directory
python

# In Python console:
>>> from app_simple import app, db
>>> with app.app_context():
...     db.create_all()
...     print("Database created!")
>>> exit()
```

### 6. Start the backend server
```bash
# Make sure you're in the backend folder with venv activated
python app_simple.py

# You should see:
# * Running on http://127.0.0.1:5001
```

✅ **Backend is now running at: http://localhost:5001**

Keep this terminal window open!

---

## 🎨 STEP 2: Setup Frontend (React)

### Open a NEW terminal window

### 1. Navigate to frontend folder
```bash
cd "C:\Users\johna\OneDrive\Desktop\Data Mantri\frontend"
```

### 2. Install Node dependencies
```bash
npm install
```

This might take a few minutes...

### 3. Setup environment variables

Create a `.env.local` file in the frontend folder:

**File: `frontend/.env.local`**
```env
# Backend API URL (empty for local - uses Vite proxy)
VITE_API_URL=

# Development Server
VITE_PORT=5173
VITE_HOST=localhost

# Environment
VITE_APP_ENV=development
```

### 4. Start the frontend development server
```bash
npm run dev
```

You should see:
```
VITE v5.x.x  ready in xxx ms

➜  Local:   http://localhost:5173/
➜  Network: use --host to expose
```

✅ **Frontend is now running at: http://localhost:5173**

---

## 🧪 STEP 3: Test the Password Reset Flow

### Test 1: Access the Application

1. Open your browser
2. Go to: **http://localhost:5173**
3. You should see the Datamantri landing page

### Test 2: Create First User / Login

**Option A: If database is empty (first time)**

The app will need an initial user. You can create one via Python:

```bash
# In backend folder, with venv activated
python

# In Python console:
>>> from app_simple import app, db, User, Organization
>>> from werkzeug.security import generate_password_hash
>>> import uuid
>>> from datetime import datetime
>>> 
>>> with app.app_context():
...     # Create organization
...     org = Organization(
...         id=str(uuid.uuid4()),
...         name="Test Organization",
...         created_at=datetime.utcnow()
...     )
...     db.session.add(org)
...     db.session.flush()
...     
...     # Create admin user
...     user = User(
...         id=str(uuid.uuid4()),
...         email="admin@test.com",
...         password_hash=generate_password_hash("Admin123!@#"),
...         first_name="Admin",
...         last_name="User",
...         role="admin",
...         is_active=True,
...         must_reset_password=False,
...         organization_id=org.id,
...         created_at=datetime.utcnow()
...     )
...     db.session.add(user)
...     db.session.commit()
...     print(f"Created admin user: admin@test.com")
>>> exit()
```

**Option B: If you already have users**

Just login with existing credentials.

### Test 3: Create a New Super Admin User

1. Login with your admin account
2. Go to **Access Management** (in the sidebar)
3. Click **"Add User"**
4. Fill in the details:
   - **Email**: `newadmin@test.com`
   - **First Name**: Test
   - **Last Name**: Admin
   - **Role**: Admin
   - **Password**: `TempPass123!@#`
5. Click **Create User**

✅ The user should be created with `must_reset_password = True`

### Test 4: Test Password Reset Flow

1. **Logout** from your current session
2. **Login** with the new user:
   - Email: `newadmin@test.com`
   - Password: `TempPass123!@#`
3. You should be automatically redirected to **Reset Password** page
4. Enter a new password (must meet all requirements):
   - Example: `NewPass123!@#`
5. Confirm the password
6. Click **"Reset Password"**
7. ✅ You should be redirected to the **Dashboard**

### Test 5: Test Direct URL Access (The 403 Fix)

1. While logged in, manually navigate to: **http://localhost:5173/reset-password**
2. ✅ Should show the reset password page (no 403 error!)
3. Try other routes:
   - http://localhost:5173/dashboard
   - http://localhost:5173/ai-chatbot
   - http://localhost:5173/database-management
4. Press **F5** to refresh on each page
5. ✅ Should stay on the same page (not 404)

---

## 🐛 Troubleshooting

### Backend Issues

**Problem: "Module not found" errors**
```bash
# Make sure venv is activated (you should see (venv) in prompt)
.\venv\Scripts\Activate.ps1

# Reinstall dependencies
pip install -r requirements.txt
```

**Problem: "Port 5001 already in use"**
```bash
# Find and kill the process
netstat -ano | findstr :5001
taskkill /PID <PID_NUMBER> /F

# Or change the port in app_simple.py (bottom of file)
```

**Problem: Database errors**
```bash
# Delete the database and recreate
rm dataviz.db

# Recreate database
python
>>> from app_simple import app, db
>>> with app.app_context():
...     db.create_all()
>>> exit()
```

### Frontend Issues

**Problem: "Cannot find module" errors**
```bash
# Delete node_modules and reinstall
rm -r node_modules
rm package-lock.json
npm install
```

**Problem: "Port 5173 already in use"**
```bash
# Kill the process
netstat -ano | findstr :5173
taskkill /PID <PID_NUMBER> /F

# Or change the port in .env.local
# VITE_PORT=5174
```

**Problem: API calls failing (CORS errors)**

Check that:
1. Backend is running on port 5001
2. Frontend .env.local has `VITE_API_URL=` (empty)
3. Check browser console for specific errors

**Problem: "apiFetch is not defined"**

This should be fixed now (I added the import). If still occurring:
```bash
# Make sure you pulled the latest changes
# Then rebuild
npm run dev
```

### Network Tab Debugging

1. Press **F12** in browser
2. Go to **Network** tab
3. Try the password reset
4. Look for failed requests (red)
5. Click on the failed request to see details

---

## 📊 Checking Backend Logs

The Flask backend will show logs in the terminal. Watch for:

```
✅ Good:
INFO: Password reset for user: newadmin@test.com
INFO: Login successful: newadmin@test.com

❌ Bad:
ERROR: Failed to reset password: [error details]
WARNING: Invalid credentials for: newadmin@test.com
```

---

## 🎯 Verification Checklist

After testing locally, verify:

- [ ] Backend starts without errors
- [ ] Frontend starts without errors
- [ ] Can access landing page
- [ ] Can login with admin account
- [ ] Can create new super admin user in Access Management
- [ ] New user has `must_reset_password = True`
- [ ] New user login redirects to reset password page
- [ ] Password reset form shows all validation rules
- [ ] Can successfully reset password with valid password
- [ ] After reset, redirected to dashboard
- [ ] Can access `/reset-password` directly (no 403)
- [ ] Browser refresh works on all pages
- [ ] Can logout and login with new password

---

## 🚀 After Local Testing Succeeds

Once everything works locally:

1. **Commit the changes** (if using git):
```bash
git add .
git commit -m "Fix: Added SPA routing config and reset password import"
git push
```

2. **Build for production**:
```bash
cd frontend
npm run build
```

3. **Deploy to production** using the appropriate config file:
   - Netlify: Use `_redirects` or `netlify.toml`
   - Vercel: Use `vercel.json`
   - Apache: Use `.htaccess`
   - Nginx: See `DEPLOYMENT_FIX.md`

---

## 📝 Quick Command Reference

**Start Backend:**
```bash
cd backend
.\venv\Scripts\Activate.ps1
python app_simple.py
```

**Start Frontend:**
```bash
cd frontend
npm run dev
```

**Stop Servers:**
- Press `Ctrl + C` in each terminal

---

## 💡 Tips

1. **Keep both terminals visible** so you can see logs from both backend and frontend
2. **Check browser console** (F12) for any JavaScript errors
3. **Test with different browsers** (Chrome, Edge, Firefox)
4. **Clear browser cache** if you see old behavior (Ctrl+Shift+R)
5. **Use incognito mode** to test without cached data

---

## ❓ Need Help?

If you encounter issues:
1. Check the error messages in terminal
2. Check browser console (F12)
3. Check Network tab for failed API calls
4. Share the error message and I'll help debug!

Happy testing! 🎉

