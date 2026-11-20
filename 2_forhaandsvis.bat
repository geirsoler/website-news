@echo off
chcp 65001 >nul
echo ============================================
echo   1. Henter nyeste fra GitHub (CMS)...
echo ============================================
git pull --rebase --autostash origin main

echo.
echo ============================================
echo   2. Bygger HTML lokalt for visning...
echo ============================================
node js/build-news.js

echo.
echo ============================================
echo   3. Apner index.html i nettleseren...
echo ============================================
start "" "index.html"