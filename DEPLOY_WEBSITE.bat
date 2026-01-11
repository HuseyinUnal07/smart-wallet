@echo off
TITLE Smart Wallet Deployment
color 0A

echo ========================================================
echo       STARTING SMART WALLET DEPLOYMENT TO VERCEL
echo ========================================================
echo.
echo [INFO] This script will deploy your application to the live web.
echo.
echo [INSTRUCTIONS]
echo 1. If asked to Log In, a browser window will open. Please log in.
echo 2. If asked "Set up and deploy?", type Y and hit Enter.
echo 3. Accept all default settings exactly as they are.
echo.
echo [IMPORTANT - Environment Variables]
echo After deployment, go to your Vercel Project Settings on the web
echo and add these two variables, or the app won't work:
echo.
echo VITE_SUPABASE_URL
echo VITE_SUPABASE_ANON_KEY
echo.
echo (Values are in your .env file)
echo.
echo Fasten your seatbelt...
echo.

call npx vercel --prod

echo.
echo ========================================================
echo                 DEPLOYMENT FINISHED
echo ========================================================
echo.
echo If successful, your LIVE URL is printed above!
echo.
pause
