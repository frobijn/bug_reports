@echo off
rem Run this batch file to set msbuild_exe

rem Check if msbuild_exe already has been set
if defined msbuild_exe goto end

rem Find msbuild_exe
if not exist "%~dp0Build_find_msbuild.bat" goto default
for /F "tokens=* USEBACKQ" %%f IN (`"%~dp0Build_find_msbuild.bat"`) DO (
	set msbuild_exe=%%f
)
if not exist "%msbuild_exe%" goto not_found
set msbuild_exe="%msbuild_exe%"
goto end

rem MSBuild not available
:not_found
echo.
echo %msbuild_exe%
echo.
set msbuild_exe="msbuild.exe"
pause

:end