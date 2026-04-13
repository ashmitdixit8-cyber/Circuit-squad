# 🚀 SwiftDrop Authentication Setup - Complete Integration Guide

## ✅ What's Been Installed & Created

### Backend (Node.js + Express + MongoDB)
- ✅ User model with password hashing (bcrypt)
- ✅ JWT authentication (tokens valid for 7 days)
- ✅ Email/Password signup & login
- ✅ Google authentication
- ✅ Protected routes with JWT middleware
- ✅ Logout functionality
- ✅ Socket.IO integration for real-time tracking

### Frontend (React)
- ✅ Signup page (email/password + Google)
- ✅ Login page (email/password + Google)
- ✅ Authentication service (API calls)
- ✅ Session management (localStorage)
- ✅ User info display in navbar
- ✅ Logout button
- ✅ Auto-redirect after authentication

---

## 📋 Step-by-Step Setup Instructions

### **STEP 1: Setup MongoDB**

#### Option A: Local MongoDB
1. Download & install MongoDB from https://www.mongodb.com/try/download/community
2. Start MongoDB service:
   ```bash
   # Windows
   mongod --dbpath "C:\data\db"
   
   # Mac/Linux
   brew services start mongodb-community
   ```

#### Option B: MongoDB Atlas (Cloud - Recommended)
1. Go to https://www.mongodb.com/cloud/atlas
2. Create free account
3. Create a cluster
4. Get connection string: `mongodb+srv://username:password@cluster.mongodb.net/swiftdrop`
5. Update `.env` file with your connection string

---

### **STEP 2: Configure Environment Variables**

Update `backend/.env`:
```env
# MongoDB Connection
MONGODB_URI=mongodb://localhost:27017/swiftdrop
# OR for MongoDB Atlas:
# MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/swiftdrop

# JWT Secret (Change this to a strong random string!)
JWT_SECRET=your-secret-key-123-change-in-production

# Port
PORT=3000

# Frontend URL
FRONTEND_URL=http://localhost:5173
```

---

### **STEP 3: Start Backend Server**

```bash
cd backend
node server.js
```

You should see:
```
╔══════════════════════════════════════════════════════════╗
║          🚀 SwiftDrop Server Running                     ║
║  Backend: http://localhost:3000                         
║  MongoDB: mongodb://localhost:27017/swiftdrop          
╚══════════════════════════════════════════════════════════╝
```

---

### **STEP 4: Start Frontend**

In a new terminal:
```bash
cd frontend
npm run dev
```

Open http://localhost:5173 in your browser

---

## 📚 API Endpoints Reference

### Authentication Endpoints

#### **POST /api/auth/signup**
Register new user with email/password
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123",
  "confirmPassword": "password123",
  "age": 25,
  "phoneNumber": "+91 98765 43210"
}
```
**Response:**
```json
{
  "message": "User registered successfully!",
  "token": "eyJhbGciOiJIUzI1NiIs...",
  "user": {
    "id": "507f1f77bcf86cd799439011",
    "name": "John Doe",
    "email": "john@example.com",
    "age": 25
  }
}
```

#### **POST /api/auth/login**
Login with email/password
```json
{
  "email": "john@example.com",
  "password": "password123"
}
```

#### **POST /api/auth/google**
Google authentication (signup or login)
```json
{
  "name": "John Doe",
  "email": "john@gmail.com",
  "age": 25
}
```

#### **GET /api/auth/profile** (Protected)
Get user profile (requires JWT token)
```
Headers: Authorization: Bearer <token>
```

#### **POST /api/auth/logout** (Protected)
Logout user (delete token on frontend)

---

## 🔐 How Authentication Works

### **Signup Flow**
1. User fills signup form → sends data to `/api/auth/signup`
2. Backend validates input, checks for duplicate email
3. Password is hashed with bcrypt
4. User saved to MongoDB
5. JWT token generated and returned
6. Token stored in localStorage
7. User redirected to dashboard

### **Login Flow**
1. User enters email & password
2. Sent to `/api/auth/login`
3. Backend finds user and compares passwords
4. If valid → JWT token generated
5. Token stored in localStorage
6. User redirected to dashboard

### **Google Login Flow**
1. User clicks "Sign with Google"
2. Firebase Google popup opens
3. After successful login → user data sent to `/api/auth/google`
4. Backend checks if user exists
5. If exists → login (no password needed)
6. If new → create user with "google" provider
7. JWT token returned and stored
8. User redirected to dashboard

### **Session Persistence**
- JWT token stored in localStorage
- On app refresh, `AppWrapper.jsx` checks if token exists
- If valid → automatically log user in
- If expired → user redirected to login

---

## 📁 File Structure

```
backend/
├── models/
│   └── User.js              # MongoDB User schema
├── routes/
│   └── auth.js              # All auth endpoints
├── middleware/
│   └── authMiddleware.js     # JWT verification
├── server.js                 # Express server
├── .env                      # Environment variables
└── package.json

frontend/
├── src/
│   ├── pages/
│   │   ├── SignupPage.jsx    # Signup form with Google
│   │   └── LoginPage.jsx     # Login form with Google
│   ├── services/
│   │   └── authService.js    # API calls & localStorage
│   ├── AppWrapper.jsx        # Auth flow manager
│   ├── swiftdrop-app.jsx     # Main app (updated)
│   ├── firebase.js           # Firebase config
│   ├── main.jsx              # Entry point
│   └── ...other files
```

---

## 🧪 Testing the System

### **Test Signup**
1. Go to http://localhost:5173
2. Click "Sign Up"
3. Fill in details:
   - Name: John Doe
   - Email: john@test.com
   - Age: 25
   - Password: test123456
4. Click "Create Account"
5. Check browser Console → should see token stored
6. Check MongoDB → new user created

### **Test Login**
1. Go to Login page
2. Enter email: john@test.com
3. Password: test123456
4. Should login successfully

### **Test Google Login**
1. Click "Sign with Google"
2. Complete Google authentication
3. Should create user or login if exists

### **Test Logout**
1. After login, click user name in navbar
2. Click "Logout"
3. Token cleared from localStorage
4. Redirected to Signup page

---

## 🐛 Troubleshooting

### **Backend won't start**
- Check if MongoDB is running: `mongodb://localhost:27017`
- Check if port 3000 is free
- Verify `backend/.env` settings

### **API calls failing (CORS error)**
- Check backend has CORS enabled: `app.use(cors())`
- Verify backend URL in `frontend/src/services/authService.js`
- Ensure backend is running

### **Login not persisting**
- Check localStorage: Open DevTools → Application → Storage → LocalStorage
- Should have `token` and `user` keys
- Check JWT secret in backend `.env`

### **Google login not working**
- Verify Firebase config in `frontend/src/firebase.js`
- Check Google OAuth credentials
- Try incognito mode (helps with cache issues)

---

## 🔒 Security Best Practices (Important!)

### **For Production:**
1. ✅ Change JWT_SECRET to random strong string
2. ✅ Use environment variables (never hardcode secrets)
3. ✅ Enable HTTPS only
4. ✅ Set secure cookie flags
5. ✅ Implement password reset flow
6. ✅ Add rate limiting on login/signup
7. ✅ Use HTTPS for all API calls
8. ✅ Validate all inputs on backend
9. ✅ Never store passwords in localStorage (already using JWT)

---

## 📝 Database Schema

### User Collection
```javascript
{
  _id: ObjectId,
  name: String (required),
  email: String (required, unique),
  password: String (hashed, required),
  age: Number,
  phoneNumber: String,
  provider: String ("email" or "google"),
  createdAt: Date,
  updatedAt: Date
}
```

---

## 🎯 Next Steps

1. ✅ Test signup, login, Google auth
2. ✅ Verify MongoDB stores users
3. ✅ Test token persistence on refresh
4. ✅ Connect dashboard to user data
5. ✅ Add password reset flow
6. ✅ Add email verification
7. ✅ Deploy to production

---

## 💡 Key Functions

### **Frontend - authService.js**
```javascript
signup(userData)        // Register user
login(email, password)  // Email/Password login
googleAuth(userData)    // Google login
logout()                // Clear session
isLoggedIn()            // Check if logged in
getStoredUser()         // Get user from localStorage
getToken()              // Get JWT token
```

### **Backend - auth.js Routes**
```
POST /api/auth/signup   → Create new user
POST /api/auth/login    → Authenticate user
POST /api/auth/google   → Google auth
GET  /api/auth/profile  → Get user profile (protected)
POST /api/auth/logout   → Logout
```

---

## ✨ Features Included

- ✅ Email/Password registration & login
- ✅ Google OAuth integration (via Firebase)
- ✅ Password hashing with bcrypt
- ✅ JWT token authentication
- ✅ Session persistence
- ✅ Protected routes
- ✅ User profile display
- ✅ Logout functionality
- ✅ Input validation
- ✅ Error handling
- ✅ Beautiful UI (no images used)
- ✅ Real-time updates with Socket.IO ready

---

## 📞 Need Help?

Check the following:
1. MongoDB connection string in `.env`
2. Backend running at http://localhost:3000
3. Frontend running at http://localhost:5173
4. Browser console for error messages
5. Network tab in DevTools to see API calls

---

**Happy coding! 🎉**
