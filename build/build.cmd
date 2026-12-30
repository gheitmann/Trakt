@echo off
setlocal enabledelayedexpansion
set "ROOT=%~dp0.."
set "PLAT=%~1"
if "%PLAT%"=="" set "PLAT=x86"
if /I "%PLAT%"=="x86" set "MSPLAT=x86"
if /I "%PLAT%"=="x64" set "MSPLAT=x64"
if "%MSPLAT%"=="" (
  echo Unsupported platform: %PLAT% 1>&2
  exit /b 1
)
set "MSBUILD=msbuild"
where msbuild >nul 2>&1
if errorlevel 1 (
  for %%p in ("%ProgramFiles(x86)%" "%ProgramFiles%") do (
    for %%s in (2019 2022) do (
      for %%e in (Community Professional Enterprise BuildTools) do (
        if not defined MSBUILD_PATH (
          set "CANDIDATE=%%~p\Microsoft Visual Studio\%%s\%%e\MSBuild\Current\Bin\MSBuild.exe"
          if exist "!CANDIDATE!" set "MSBUILD_PATH=!CANDIDATE!"
        )
      )
    )
  )
)
if defined MSBUILD_PATH set "MSBUILD=%MSBUILD_PATH%"
"%MSBUILD%" "%ROOT%\TraktPlugin.sln" /p:Configuration=Release /p:Platform=%MSPLAT% /m
if errorlevel 1 exit /b 1
if not exist "%ROOT%\TraktPlugin\bin\Release\TraktPlugin.dll" (
  echo Build output missing: TraktPlugin.dll 1>&2
  exit /b 1
)
exit /b 0
