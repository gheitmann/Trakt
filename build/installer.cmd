@echo off
setlocal
set "ROOT=%~dp0.."
if not exist "%ROOT%\MPEI\Release" mkdir "%ROOT%\MPEI\Release"
python "%ROOT%\build-tools\build_mpe1.py" --config "%ROOT%\packaging\mpe1.json" --output "%ROOT%\MPEI\Release\TraktPlugin.mpe1"
if errorlevel 1 exit /b 1
python "%ROOT%\build-tools\verify_mpe1.py" "%ROOT%\MPEI\Release\TraktPlugin.mpe1"
if errorlevel 1 exit /b 1
exit /b 0
