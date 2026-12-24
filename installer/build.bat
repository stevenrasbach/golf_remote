@echo off
rem Builds dist\Golf-Remote-Setup.exe on Windows.
rem Needs Python 3 (python.org) and NSIS 3 (nsis.sourceforge.io).
cd /d "%~dp0.."
py -m pip install --upgrade pyinstaller || exit /b 1
py -m PyInstaller --noconfirm --onedir --windowed --noupx --name "Golf Remote" ^
  --icon "%CD%\installer\golf_remote.ico" --version-file "%CD%\installer\version.txt" ^
  --exclude-module ssl --exclude-module tkinter --exclude-module sqlite3 ^
  --specpath build golf_remote.py || exit /b 1
set "MAKENSIS=%ProgramFiles(x86)%\NSIS\makensis.exe"
if not exist "%MAKENSIS%" set "MAKENSIS=makensis"
"%MAKENSIS%" installer\installer.nsi || exit /b 1
echo Done: dist\Golf-Remote-Setup.exe
