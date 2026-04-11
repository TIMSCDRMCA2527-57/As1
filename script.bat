@echo off

echo Running script...

REM Delete old report folder
if exist report rmdir /s /q report

mkdir report

echo ^<html^> > report\index.html
echo ^<body^> >> report\index.html
echo ^<h1^>Build Success^</h1^> >> report\index.html
echo ^<p^>Date: %date% %time%^</p^> >> report\index.html
echo ^</body^> >> report\index.html
echo ^</html^> >> report\index.html
