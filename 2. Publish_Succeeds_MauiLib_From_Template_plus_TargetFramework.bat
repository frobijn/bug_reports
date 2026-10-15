@echo off
call "%~dp0bat\Build_set_msbuild.bat"
echo on
%msbuild_exe% MauiLib_From_Template_plus_TargetFramework\MauiLib1.csproj /t:Publish --property:TargetFramework=net10.0-windows10.0.19041.0
pause
