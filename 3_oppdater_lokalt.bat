@echo off
chcp 65001 >nul
echo ============================================
echo   Henter endringer fra GitHub (f.eks. CMS)...
echo ============================================
git pull --rebase --autostash origin main

echo.
echo ============================================
echo   Bygger nyhetssider og oppdaterer HTML lokalt...
echo ============================================
node js/build-news.js
if %errorlevel% neq 0 (
    echo.
    echo [FEIL] Kunne ikke kjore node js/build-news.js!
    echo Sjekk at Node.js er installert, eller se feilmeldingen over.
    pause
    exit /b %errorlevel%
)

echo.
echo ============================================
echo   Ferdig! Lokale filer er oppdatert og bygget.
echo ============================================
pause