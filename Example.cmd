@echo off
cd /d "%~dp0"
call Start.cmd --source runs/synthetic/motion.mp4 --words words.txt
pause
