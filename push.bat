@echo off
:: Check if the user provided a commit message
if "%~1"=="" (
    echo Error: You must provide a commit message in quotes!
    echo Usage: push "Your message here"
    goto :end
)

echo --- Starting Automated Backup ---

git add .
git commit -m "%~1"
git push origin main

echo --- Backup Complete! ---

:end
pause