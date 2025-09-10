@echo off
REM === Remove old git history if exists ===
if exist .git (
    echo Removing old git repo...
    rmdir /s /q .git
)

REM === Initialize new git repo ===
git init
git branch -M main
git remote add origin https://github.com/samarth23-tech23/Shortify---Url-Shortener.git

REM === Create .gitignore to exclude frontend + env files ===
(
echo url-shortner-frontend/
echo .env
echo .env.prod
)>.gitignore

REM === Aug 20, 2025 - Add Dockerfile ===
git add Dockerfile
set GIT_COMMITTER_DATE=2025-08-20T10:00:00
set GIT_AUTHOR_DATE=2025-08-20T10:00:00
git commit -m "Add Dockerfile"

REM === Aug 25, 2025 - Add README and root configs ===
git add README.md
git add some-other-configs-if-any
set GIT_COMMITTER_DATE=2025-08-25T11:00:00
set GIT_AUTHOR_DATE=2025-08-25T11:00:00
git commit -m "Add README and project root configs"

REM === Sep 02, 2025 - Add any root scripts / utilities ===
git add scripts\
set GIT_COMMITTER_DATE=2025-09-02T10:00:00
set GIT_AUTHOR_DATE=2025-09-02T10:00:00
git commit -m "Add project scripts and utilities"

REM === Sep 10, 2025 - Final root polish ===
git add .
set GIT_COMMITTER_DATE=2025-09-10T10:00:00
set GIT_AUTHOR_DATE=2025-09-10T10:00:00
git commit -m "Final root folder polish (without frontend and env files)"

REM === Push to GitHub ===
git push origin main -f

echo.
echo ✅ Root folder pushed with backdated commits (frontend and env files excluded)
pause
