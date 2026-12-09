@echo off
REM Uploads the Last Signal support + privacy pages to the public GitHub repo (GitHub Pages).
setlocal
cd /d "%~dp0"
set LOG=%~dp0site.log
echo Site upload %date% %time% > "%LOG%"
if not exist ".git" git init -b main >> "%LOG%" 2>&1
git config --local user.name "Big Arch Dev"
git config --local user.email "bigarchdev@gmail.com"
git remote get-url origin >nul 2>nul || git remote add origin https://github.com/bigarchdev-spec/lastsignal-site.git
git add -A >> "%LOG%" 2>&1
git commit -q -m "Site update %DATE% %TIME%" >> "%LOG%" 2>&1
git push -u origin main >> "%LOG%" 2>&1
echo PUSH_EXIT %ERRORLEVEL% >> "%LOG%"
