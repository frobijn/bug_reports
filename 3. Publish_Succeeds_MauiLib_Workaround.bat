@echo off
call "%~dp0bat\Build_set_msbuild.bat"
echo on
%msbuild_exe% MauiLib_Workaround\MauiLib2.csproj /t:Publish
pause
