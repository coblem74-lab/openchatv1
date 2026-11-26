@echo off
REM Run this on Windows. Requires Python 3 and: pip install pyinstaller pywebview
cd /d "%~dp0"
pip install pyinstaller pywebview || goto :err

REM 1) Standalone thin clients (no Python needed on the user's PC)
pyinstaller --onefile --name openchat  openchat.py  || goto :err
pyinstaller --onefile --name opensongs opensongs.py || goto :err

REM 2) Small exe launchers that run openchat.py / opensongs.py with the installed Python
copy /y launcher_exe.py _l_openchat.py  >nul
copy /y launcher_exe.py _l_opensongs.py >nul
pyinstaller --onefile --name openchat-py  _l_openchat.py  || goto :err
pyinstaller --onefile --name opensongs-py _l_opensongs.py || goto :err
del _l_openchat.py _l_opensongs.py

mkdir release 2>nul
copy /y dist\openchat.exe release\ >nul
copy /y dist\opensongs.exe release\ >nul
copy /y dist\openchat-py.exe release\openchat-py.exe >nul
copy /y dist\opensongs-py.exe release\opensongs-py.exe >nul
copy /y openchat.py release\ >nul & copy /y opensongs.py release\ >nul
copy /y openchat.bat release\ >nul & copy /y openchat.cmd release\ >nul
copy /y opensongs.bat release\ >nul & copy /y opensongs.cmd release\ >nul
copy /y sync_host.txt release\ >nul
copy /y start_tunnel.cmd release\ >nul
echo Done. Give people the files in the "release" folder.
exit /b 0
:err
echo Build failed.
exit /b 1
