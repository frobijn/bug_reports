# Microsoft.NET.Sdk uses TargetFramework

This branch contains files that demonstrate the [issue](https://developercommunity.visualstudio.com/t/MicrosoftNETSdk-uses-TargetFramework-b/11164072) that leads me to conclude that the Microsoft.NET.Sdk MSBuild import files use the TargetFramework property before it is assigned.

## 1. MAUI library created from template

The `MauiLib_From_Template_plus_TargetFramework\MauiLib1.csproj` project has been created from the Maui class library template.
The project is modified:

- `MauiLib1.csproj`
	- `TargetFrameworks` for non-Window platforms are removed.
	- TargetFramework for Windows is added.
- `Properties\PublishProfiles\Test.pubxml`
	- Regular profile to publish the library to a folder.

There are two .bat files for this library:

- `1. Publish_Fails_MauiLib_From_Template_plus_TargetFramework.bat`
	This is essentially `MSBuild MauiLib1.csproj /t:Publish`. The build fails with a cryptic error message.

- `2. Publish_Succeeds_MauiLib_From_Template_plus_TargetFramework.bat`
	This is essentially `MSBuild MauiLib1.csproj /t:Publish /p:TargetFramework=net10.0-windows10.0.19041.0`. The publish succeeds. But `TargetFramework` is already specified in the .csproj file in accordance with the [documentation](https://learn.microsoft.com/en-us/dotnet/standard/frameworks) and should not be necessary!

## 2. Workaround
It is possible to rewrite the .csproj so that `MSBuild MauiLib1.csproj /t:Publish` is sufficient.

The `MauiLib_Workaround\MauiLib2.csproj` project is a copy of the `MauiLib_From_Template_plus_TargetFramework\MauiLib1.csproj` project but:

- `MauiLib2.csproj`
	- Rewritten using [explicit top and bottom imports](https://learn.microsoft.com/en-us/dotnet/core/project-sdk/overview)
	- The `TargetFramework` property is set *before* the SDK-import instead of *after*.

There is one .bat file for this library:

- `3. Publish_Succeeds_MauiLib_Workaround.bat`
	This is essentially `MSBuild MauiLib2.csproj /t:Publish`. The publish succeeds.
