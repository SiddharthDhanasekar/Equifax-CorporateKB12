@echo off
REM 🏢 Corporate-Friendly Startup Script for Windows

echo 🏢 Starting Equifax Knowledge Base (Corporate Version)...

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed!
    echo Please contact IT support to install Node.js
    echo Or download from: https://nodejs.org/
    pause
    exit /b 1
)

REM Check if npm is installed
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ npm is not installed!
    echo Please contact IT support to install npm
    pause
    exit /b 1
)

REM Check if package.json exists
if not exist "package.json" (
    echo ❌ package.json not found!
    echo Please make sure you're in the correct directory.
    echo Current directory: %cd%
    pause
    exit /b 1
)

echo ✅ Node.js and npm found
echo 📦 Installing dependencies...

REM Install dependencies with corporate-friendly flags
npm install --no-optional --no-audit --no-fund

if %errorlevel% neq 0 (
    echo ❌ Failed to install dependencies
    echo Try running: npm cache clean --force ^&^& npm install --no-optional
    pause
    exit /b 1
)

echo ✅ Dependencies installed successfully
echo 🌐 Starting development server...

REM Start the development server
npm run dev

echo 🎉 Application started!
echo 📱 Open your browser and go to: http://localhost:3000
echo 🛑 Press Ctrl+C to stop the server
pause
