@echo off
rem Run this batch file to locate msbuild
rem It is called from Build_set_msbuild.bat
setlocal

set msbuild_exe=
if exist "%ProgramFiles%\Microsoft Visual Studio\Installer\vswhere.exe" goto vsi_pf
if exist "%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" goto vsi_pf86
set msbuild_exe=Cannot find the Visual Studio Installer. Make sure to install Visual Studio 2026.
goto tools_only

:vsi_pf86
setlocal enabledelayedexpansion
for /f "tokens=* usebackq" %%i in (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -version [18.0^,19.0^) -requires Microsoft.Component.MSBuild -find MSBuild\**\Bin\amd64\MSBuild.exe`) do (
  if "A%msbuild_exe%" == "A" set msbuild_exe=%%i
)
setlocal disabledelayedexpansion

if not "A%msbuild_exe%" == "A" goto end

setlocal enabledelayedexpansion
for /f "tokens=* usebackq" %%i in (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -version [18.0^,19.0^) -requires Microsoft.Component.MSBuild -find MSBuild\**\Bin\MSBuild.exe`) do (
  if "A%msbuild_exe%" == "A" set msbuild_exe=%%i
)
setlocal disabledelayedexpansion
goto check_msbuild

:vsi_pf
setlocal enabledelayedexpansion
for /f "tokens=* usebackq" %%i in (`"%ProgramFiles%\Microsoft Visual Studio\Installer\vswhere.exe" -version [18.0^,19.0^) -requires Microsoft.Component.MSBuild -find MSBuild\**\Bin\amd64\MSBuild.exe`) do (
  if "A%msbuild_exe%" == "A" set msbuild_exe=%%i
)
setlocal disabledelayedexpansion

if not "A%msbuild_exe%" == "A" goto end

setlocal enabledelayedexpansion
for /f "tokens=* usebackq" %%i in (`"%ProgramFiles%\Microsoft Visual Studio\Installer\vswhere.exe" -version [18.0^,19.0^) -requires Microsoft.Component.MSBuild -find MSBuild\**\Bin\MSBuild.exe`) do (
  if "A%msbuild_exe%" == "A" set msbuild_exe=%%i
)
setlocal disabledelayedexpansion

:check_msbuild
if "A%msbuild_exe%" == "A" goto tools_only
goto end

:tools_only
rem In case only the Build tools have been installed:
set msbuild_exe=%ProgramFiles%\Microsoft Visual Studio\2026\BuildTools\MSBuild\Current\Bin\msbuild.exe
if exist "%msbuild_exe%" goto end
set msbuild_exe=%ProgramFiles(x86)%\Microsoft Visual Studio\2026\BuildTools\MSBuild\Current\Bin\msbuild.exe
if exist "%msbuild_exe%" goto end
echo.
set msbuild_exe=Cannot find a Visual Studio 2026 edition.
goto end

:end
echo %msbuild_exe%