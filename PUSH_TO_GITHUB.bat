@echo off
TITLE Smart Wallet - Push to GitHub
color 0B

echo ========================================================
echo       PUSH PROJECT TO GITHUB
echo ========================================================
echo.
echo [STEP 1] Go to https://github.com/new and create a new repository.
echo          - Make it PUBLIC.
echo          - Do NOT add a README, .gitignore, or License.
echo.
echo [STEP 2] Copy the HTTPS URL (e.g., https://github.com/username/repo.git)
echo.

set /p repo_url="[STEP 3] Paste your Repository URL here: "

if "%repo_url%"=="" goto error

echo.
echo ---------------------------------------
echo [1/5] Initializing Git...
if not exist .git git init

echo [2/5] Adding all files...
git add .

echo [3/5] Committing files...
git commit -m "Final submission ready for deployment"

echo [4/5] Renaming branch to main...
git branch -M main

echo [5/5] linking to remote and pushing...
git remote remove origin 2>nul
git remote add origin %repo_url%
git push -u origin main

echo.
echo ========================================================
echo                 SUCCESSFULLY PUSHED!
echo ========================================================
echo.
echo Your code is now live on GitHub at:
echo %repo_url%
echo.
pause
exit

:error
echo.
echo [ERROR] You did not enter a URL. Please try again.
pause
