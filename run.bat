@echo off
rem Compile and start the portal.   Usage: run.bat [--reset]
if not exist out mkdir out
dir /s /b src\*.java > sources.txt
javac -encoding UTF-8 -d out @sources.txt
if errorlevel 1 goto end
java -cp out portal.Main %*
:end
del sources.txt 2>nul
