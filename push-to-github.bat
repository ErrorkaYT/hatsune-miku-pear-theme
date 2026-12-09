@echo off
cd /d "%~dp0"

echo === Hatsune Miku theme: git init and push ===
echo.

git init -b main
git config user.name "ErrorkaYT"
git config user.email "ErrorkaYT@users.noreply.github.com"
git add .
git commit -m "Hatsune Miku CSS theme for Pear Desktop"
git remote remove origin 2>nul
git remote add origin https://github.com/ErrorkaYT/hatsune-miku-pear-theme.git
git push -u origin main

echo.
echo Done! If a login window appeared - sign in to GitHub in it.
pause
