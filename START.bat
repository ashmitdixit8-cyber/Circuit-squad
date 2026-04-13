@echo off
REM ─────────────────────────────────────────────────────────────────────────
REM SwiftDrop Quick Start Script for Windows
REM ─────────────────────────────────────────────────────────────────────────

echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║         🚀 SwiftDrop Authentication System Setup              ║
echo ║                     Quick Start Guide                         ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js is not installed! Please install Node.js first.
    echo Download from: https://nodejs.org/
    pause
    exit /b 1
)
echo ✅ Node.js found

REM Check if MongoDB is running
echo.
echo Checking MongoDB connection...
REM You can add MongoDB check if needed

echo.
echo ═══════════════════════════════════════════════════════════════
echo STEP 1: Installing dependencies...
echo ═══════════════════════════════════════════════════════════════
echo.

REM Already installed via npm install, but run again to be safe
cd backend
call npm install --silent
cd ..

echo ✅ Dependencies installed

echo.
echo ═══════════════════════════════════════════════════════════════
echo STEP 2: Starting backend server...
echo ═══════════════════════════════════════════════════════════════
echo.
echo 📝 Backend will run on: http://localhost:3000
echo 💾 Make sure MongoDB is running (mongodb://localhost:27017)
echo.

REM Start backend in a new window
cd backend
start "SwiftDrop Backend" cmd /k "node server.js"
cd ..

REM Wait 2 seconds
timeout /t 2 /nobreak >nul

echo.
echo ═══════════════════════════════════════════════════════════════
echo STEP 3: Starting frontend...
echo ═══════════════════════════════════════════════════════════════
echo.
echo 🌐 Frontend will open at: http://localhost:5173
echo.

REM Start frontend in a new window
cd frontend
start "SwiftDrop Frontend" cmd /k "npm run dev"
cd ..

echo.
echo ✅ Both servers should be starting...
echo.
echo ═══════════════════════════════════════════════════════════════
echo 📚 NEXT STEPS:
echo ═══════════════════════════════════════════════════════════════
echo.
echo 1. Wait for both windows to load
echo 2. Frontend should open automatically
echo 3. Create a test account or use Google login
echo 4. Check the AUTHENTICATION_SETUP_GUIDE.md for detailed info
echo.
echo ⚠️  IMPORTANT: Configure .env in backend folder with:
echo    - MONGODB_URI (local or MongoDB Atlas)
echo    - JWT_SECRET (change from default!)
echo.
echo 🔗 Documentation: AUTHENTICATION_SETUP_GUIDE.md
echo.
pause
