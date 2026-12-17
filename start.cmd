@echo off
setlocal
cd /d "%~dp0"
set "runtime=node.exe"
if exist "D:\Program Files\nodejs\node.exe" set "runtime=D:\Program Files\nodejs\node.exe"
"%runtime%" server.cjs --open
if errorlevel 1 pause
