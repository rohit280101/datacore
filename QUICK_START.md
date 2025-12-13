# 🚀 QUICK START - Your Local Datamantri Setup

## ✅ WHAT'S BEEN DONE

I've set up everything for you! Here's the status:

### Backend ✅
- ✅ Python 3.14 installed
- ✅ Virtual environment created
- ✅ All dependencies installed
- ✅ Database created (dataviz.db)
- ✅ Admin user created
- ✅ Backend server running on **http://localhost:5001**

### Frontend ✅
- ✅ Node.js 24.11 installed
- ✅ All dependencies installed
- ✅ Configuration file created
- ⚠️ **Frontend server needs to be started manually**

### Code Fixes ✅
- ✅ Added SPA routing configurations
- ✅ Fixed missing import in ResetPassword.tsx
- ✅ Ready to test password reset functionality

---

## 🎯 NEXT STEP: Start Frontend (Manual)

The backend is already running. You just need to start the frontend:

###  Open a NEW PowerShell/Terminal Window

1. Press **Windows Key**
2. Type **PowerShell**
3. Press **Enter**

### Run these commands:

```powershell
# Go to frontend folder
cd "C:\Users\johna\OneDrive\Desktop\Data Mantri\frontend"

# Start the development server
npm run dev
```

You should see:

```
VITE v5.x.x  ready in xxx ms

➜  Local:   http://localhost:5173/
➜  Network: use --host to expose
➜  press h + enter to show help
```

---

## 🧪 TEST THE PASSWORD RESET FIX

Once the frontend starts, follow these steps:

### Step 1: Access the Application
1. Open your browser
2. Go to: **http://localhost:5173**
3. You should see the Datamantri landing page

### Step 2: Login as Admin
1. Click **Login** button
2. Enter credentials:
   - **Email**: `admin@test.com`
   - **Password**: `Admin123!@#`
3. Click **Sign In**

### Step 3: Create a Test User (Super Admin)
1. In the sidebar, go to **Access Management**
2. Click **"Add User"** button
3. Fill in the details:
   - **Email**: `testadmin@test.com`
   - **First Name**: Test
   - **Last Name**: Admin
   - **Role**: Admin (or Super Admin)
   - **Password**: `TempPass123!@#`
   - **Organization**: Test Organization
4. Click **Create User**

The user will be created with `must_reset_password = True`

### Step 4: Test Password Reset Flow
1. **Logout** from admin account (click your name → Logout)
2. **Login** with the new test user:
   - Email: `testadmin@test.com`
   - Password: `TempPass123!@#`
3. ✅ **You should be automatically redirected to the reset password page**
4. Enter a new password that meets all requirements:
   - At least 8 characters
   - 1 uppercase letter (A-Z)
   - 1 lowercase letter (a-z)
   - 1 number (0-9)
   - 1 special character (!@#$%...)
   - **Example**: `NewPass123!@#`
5. Confirm the password
6. Click **"Reset Password"**
7. ✅ **You should be redirected to the dashboard**

### Step 5: Test the Fix (Direct URL Access)
1. While logged in, manually go to: `http://localhost:5173/reset-password`
2. ✅ **Should show the reset password page (no 403 error!)**
3. Try other routes:
   - `http://localhost:5173/dashboard`
   - `http://localhost:5173/ai-chatbot`
   - `http://localhost:5173/database-management`
4. Press **F5** to refresh on each page
5. ✅ **Should stay on the same page (not 404)**

---

## 🎉 SUCCESS CRITERIA

If all these work, the fix is successful:
- ✅ No 403 error when accessing `/reset-password` directly
- ✅ Password reset flow works for new users
- ✅ Browser refresh works on all routes
- ✅ Can login with new password after reset

---

## 🐛 Troubleshooting

### Frontend won't start?

**Error**: "Port 5173 already in use"
```powershell
# Find and kill the process
netstat -ano | findstr :5173
taskkill /PID <PID_NUMBER> /F

# Then start again
npm run dev
```

**Error**: Module errors
```powershell
# Delete and reinstall
rm -r node_modules
npm install
npm run dev
```

### Backend not responding?

Check if it's running:
```powershell
netstat -ano | findstr :5001
```

If not, restart it:
```powershell
cd "C:\Users\johna\OneDrive\Desktop\Data Mantri\backend"
.\venv\Scripts\Activate.ps1
python app_simple.py
```

### Can't login?

Make sure you're using the correct credentials:
- Email: `admin@test.com`
- Password: `Admin123!@#`

### API errors in browser console?

1. Press **F12** to open Developer Tools
2. Go to **Console** tab
3. Look for error messages
4. Go to **Network** tab
5. Look for failed API calls (red color)

---

## 📊 Check Server Status

### Backend Status:
```powershell
# Check if running
netstat -ano | findstr :5001
```

### Frontend Status:
```powershell
# Check if running
netstat -ano | findstr :5173
```

### Both Running?
If both show results, you're good to go! Open http://localhost:5173 in your browser.

---

## 🎯 Your Current State

**Backend**: ✅ Running on http://localhost:5001  
**Frontend**: ⚠️ **Start it manually (see above)**  
**Database**: ✅ Initialized with admin user  
**Config**: ✅ All configuration files created  

---

## 💡 Quick Tips

1. Keep both terminal windows open (backend + frontend)
2. Watch for errors in both terminals
3. Check browser console (F12) for frontend errors
4. Backend logs show in its terminal window
5. Use **Ctrl + C** to stop servers when done

---

## 📞 Need Help?

If something isn't working:
1. Share the error message from terminal or browser console
2. Tell me which step you're stuck on
3. I'll help you debug!

---

## 🚀 READY TO TEST!

1. **Start the frontend** (instructions above)
2. **Open browser** to http://localhost:5173
3. **Follow the test steps**
4. **Verify the 403 fix works**

Let me know how it goes! 🎉

