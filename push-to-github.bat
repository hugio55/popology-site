@echo off
echo Pushing to GitHub...

REM Remove old remote if exists
git remote remove origin 2>nul

REM Add your repository (update the name if you chose a different one)
git remote add origin https://github.com/hugio55/popology-site.git

REM Push to GitHub
git push -u origin main

echo.
echo Successfully pushed to GitHub!
echo.
echo Now enable GitHub Pages:
echo 1. Go to: https://github.com/hugio55/popology-site/settings/pages
echo 2. Under "Source", select "Deploy from a branch"
echo 3. Branch: main, Folder: / (root)
echo 4. Click Save
echo.
echo Your site will be available at:
echo https://hugio55.github.io/popology-site/
echo.
pause