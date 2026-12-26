@echo off
setlocal
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
  py -3 -m venv .venv
  if errorlevel 1 goto failed
)
if not exist ".venv\Lib\site-packages\cv2\__init__.py" (
  ".venv\Scripts\python.exe" -m pip install -r requirements.txt
  if errorlevel 1 goto failed
)
".venv\Scripts\python.exe" -m ar_wordsearch --source 0 --words words.txt %*
if errorlevel 1 goto failed
exit /b 0
:failed
echo Could not start. Check the message above.
pause
exit /b 1
