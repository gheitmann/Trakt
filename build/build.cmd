@echo off
setlocal
set "ROOT=%~dp0.."
set "PLAT=%~1"
if "%PLAT%"=="" set "PLAT=x86"
if /I "%PLAT%"=="x86" set "MSPLAT=x86"
if /I "%PLAT%"=="x64" set "MSPLAT=x64"
if "%MSPLAT%"=="" (
  echo Unsupported platform: %PLAT% 1>&2
  exit /b 1
)
msbuild "%ROOT%\TraktPlugin.sln" /p:Configuration=Release /p:Platform=%MSPLAT% /m
if errorlevel 1 exit /b 1
if not exist "%ROOT%\TraktPlugin\bin\Release\TraktPlugin.dll" (
  echo Build output missing: TraktPlugin.dll 1>&2
  exit /b 1
)
exit /b 0
