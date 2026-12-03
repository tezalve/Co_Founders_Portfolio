@echo off
cd /d "%~dp0"
echo Publishing changes to GitHub (Vercel will redeploy automatically)...
echo.
set "msg="
set /p msg=Short note about the change (or just press Enter): 
if "%msg%"=="" set "msg=Update site"
git add .
git commit -m "%msg%"
git push
echo.
echo Done. The live site updates in about a minute.
pause
