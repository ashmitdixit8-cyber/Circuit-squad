# 🚀 SwiftDrop - Quick Reference Commands

## Installation & Setup

### 1. Install Backend Dependencies
```bash
cd backend
npm install mongoose bcrypt jsonwebtoken cors dotenv
```

### 2. Configure Environment
```bash
# Create/Edit backend/.env
MONGODB_URI=mongodb://localhost:27017/swiftdrop
JWT_SECRET=your-random-secret-key-change-this
PORT=3000
FRONTEND_URL=http://localhost:5173
```

---

## Running the Application

### Option A: Manual (Two Terminals)

**Terminal 1 - Backend:**
```bash
cd backend
node server.js
```
✅ You'll see: "✅ MongoDB connected successfully!"

**Terminal 2 - Frontend:**
```bash
cd frontend
npm run dev
```
✅ Opens http://localhost:5173

### Option B: Quick Start (Windows)
```bash
# Just double-click this file
START.bat
```
This opens both servers automatically!

---

## Testing

### Test Signup
```
1. Go to http://localhost:5173
2. Click "Sign Up"
3. Fill form:
   - Name: Test User
   - Email: test@example.com
   - Password: test123456
   - Age: 25
4. Click "Create Account"
5. Check browser console for success
```

### Test Login
```
1. Use email: test@example.com
2. Password: test123456
3. Click "Login"
4. Should see user name in navbar
```

### Test Google Login
```
1. Click "Sign with Google"
2. Complete Google authentication
3. User created or logged in automatically
```

### Test Logout
```
1. After login, click user name in navbar
2. Click "Logout"
3. Redirected to signup page
```

---

## MongoDB Commands

### Local MongoDB

**Start MongoDB:**
```bash
# Windows
mongod --dbpath "C:\data\db"

# Mac
brew services start mongodb-community

# Linux
sudo service mongod start
```

**Check if running:**
```bash
# Connect to MongoDB shell
mongosh
# or
mongo

# In mongo shell
db.version()  # Should return version number
```

**View Users:**
```bash
# In mongo shell
use swiftdrop
db.users.find().pretty()
db.users.findOne()  # Find first user
```

**Delete Test Data:**
```bash
# In mongo shell
db.users.deleteMany({})  # Delete all users
```

### MongoDB Atlas (Cloud)

**Get Connection String:**
1. Go to https://www.mongodb.com/cloud/atlas
2. Create cluster
3. Get connection string
4. Update `.env`:
```
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/swiftdrop
```

---

## API Testing with cURL

### Signup
```bash
curl -X POST http://localhost:3000/api/auth/signup \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "password": "password123",
    "confirmPassword": "password123",
    "age": 25,
    "phoneNumber": "+91 9876543210"
  }'
```

### Login
```bash
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123"
  }'
```

### Google Auth
```bash
curl -X POST http://localhost:3000/api/auth/google \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@gmail.com",
    "age": 25
  }'
```

### Get Profile (Protected)
```bash
# Replace TOKEN with actual JWT token
curl -X GET http://localhost:3000/api/auth/profile \
  -H "Authorization: Bearer TOKEN"
```

---

## Debugging

### Check Backend Logs
```bash
# Terminal shows:
✅ MongoDB connected successfully!
👤 User connected: socket-id
```

### Check Frontend Console
```javascript
// Open browser DevTools (F12)
// Go to Console tab
// Should see: ✅ Firebase initialized successfully!

// Check localStorage
localStorage.getItem("token")      // JWT token
localStorage.getItem("user")       // User JSON
```

### Check API Calls
```
DevTools → Network tab
1. Look for POST requests to /api/auth/signup
2. Check Response → should have token
3. Headers → Authorization: Bearer <token>
```

### Check MongoDB
```bash
# Connect to MongoDB
mongosh
use swiftdrop
db.users.find().pretty()

# Should show user with hashed password
```

---

## Environment Variables Cheat Sheet

```bash
# .env file location
backend/.env

# Required variables
MONGODB_URI=mongodb://localhost:27017/swiftdrop
JWT_SECRET=change-this-to-random-string
PORT=3000
FRONTEND_URL=http://localhost:5173

# Examples for MongoDB Atlas
MONGODB_URI=mongodb+srv://user:pass@cluster.mongodb.net/swiftdrop
```

---

## Useful npm Commands

```bash
# Backend
cd backend
npm install                    # Install dependencies
npm start                     # Run server (if configured)
node server.js                # Direct run
npm devDependencies           # List dependencies

# Frontend
cd frontend
npm install                   # Install dependencies
npm run dev                   # Development server
npm run build                 # Production build
npm run lint                  # Check errors
```

---

## File Editing

### Edit Backend Config
```bash
# Edit environment
nano backend/.env      # Unix/Mac
edit backend\.env      # Windows CMD

# Edit server
nano backend/server.js
```

### Edit Frontend Config
```bash
# Edit Firebase config
nano frontend/src/firebase.js

# Edit API base URL
nano frontend/src/services/authService.js
# Change: const API_BASE_URL = "...";
```

---

## Common Errors & Solutions

| Error | Solution |
|-------|----------|
| `Cannot connect to MongoDB` | Start MongoDB service |
| `Port 3000 already in use` | Change PORT in .env or kill process |
| `CORS error` | Ensure backend CORS enabled |
| `Token not working` | Check JWT_SECRET matches |
| `Email already exists` | Use different email for testing |
| `Password too short` | Use 6+ characters |
| `Google popup blocked` | Allow popups in browser |

---

## Database Backup/Restore

### Backup MongoDB (Local)
```bash
# Backup all databases
mongodump --out ./backup_folder

# Backup specific database
mongodump --db swiftdrop --out ./swiftdrop_backup
```

### Restore MongoDB
```bash
# Restore all databases
mongorestore ./backup_folder

# Restore specific database
mongorestore ./swiftdrop_backup --db swiftdrop
```

---

## Production Deployment

### Before Deploying:
```bash
# 1. Change environment variables
# backend/.env
MONGODB_URI=mongodb+srv://prod-user:prod-pass@...
JWT_SECRET=long-random-string-min-32-chars
NODE_ENV=production
PORT=3000

# 2. Build frontend
cd frontend
npm run build

# 3. Test build locally
npm run preview

# 4. Ensure HTTPS is configured
```

### Deploy Options:
- Backend: Heroku, Railway, Render, AWS
- Frontend: Vercel, Netlify, GitHub Pages
- Database: MongoDB Atlas (recommended)

---

## File Locations

```
Important files to remember:

Backend configuration:
- backend/.env           (Secrets & config)
- backend/server.js      (Main entry)
- backend/routes/auth.js (API endpoints)

Frontend configuration:
- frontend/src/firebase.js         (Firebase setup)
- frontend/src/services/authService.js (API client)
- frontend/src/AppWrapper.jsx      (Auth logic)

Documentation:
- AUTHENTICATION_SETUP_GUIDE.md
- ARCHITECTURE_DIAGRAM.md
- SETUP_SUMMARY.md
```

---

## Quick Troubleshooting Checklist

- [ ] Node.js installed? `node --version`
- [ ] MongoDB running? Test connection
- [ ] Both npm install done? (backend & frontend)
- [ ] .env configured? Check MONGODB_URI
- [ ] Backend running? Should see ✅ MongoDB connected
- [ ] Frontend running? Check http://localhost:5173
- [ ] Can create account? Check browser console for errors
- [ ] Can login? Check localStorage for token
- [ ] User in database? Check MongoDB with mongosh

---

## Key Endpoints Reference

```
POST   /api/auth/signup      → Create account
POST   /api/auth/login       → Login
POST   /api/auth/google      → Google auth
GET    /api/auth/profile     → Get user (protected)
POST   /api/auth/logout      → Logout
GET    /health               → Server status
```

---

## JavaScript Useful Snippets

###Check if logged in (Frontend Console)
```javascript
// Check if user exists
localStorage.getItem("token");
localStorage.getItem("user");

// Get user data
JSON.parse(localStorage.getItem("user"));

// Clear localStorage
localStorage.clear();
```

### Test API (Frontend Console)
```javascript
// Test signup
fetch('http://localhost:3000/api/auth/signup', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    name: 'Test',
    email: 'test@example.com',
    password: 'test123456',
    confirmPassword: 'test123456'
  })
}).then(r => r.json()).then(d => console.log(d));
```

---

## Performance Tips

```bash
# Build production frontend
cd frontend
npm run build    # Creates optimized build in dist/

# Check bundle size
npm run build    # Shows bundle analysis

# Frontend performance
# Monitor Network tab in DevTools
# Check Console for errors/warnings
```

---

## Security Checklist

- ✅ Change JWT_SECRET from default
- ✅ Use HTTPS in production
- ✅ Use MongoDB Atlas (not localhost in prod)
- ✅ Enable rate limiting (add later)
- ✅ Validate all inputs
- ✅ Never log passwords/tokens
- ✅ Use environment variables for secrets
- ✅ Keep dependencies updated

---

**Happy coding! 🎉**

For more detailed info, see:
- AUTHENTICATION_SETUP_GUIDE.md
- ARCHITECTURE_DIAGRAM.md
- SETUP_SUMMARY.md
