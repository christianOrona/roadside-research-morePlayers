@echo off
setlocal EnableDelayedExpansion

set GAME_DIR=M:\SteamLibrary\steamapps\common\Roadside Research
set PLUGINS_DIR=%GAME_DIR%\BepInEx\plugins
set PROJECT_DIR=%~dp0

echo =============================================
echo  MaxPlayersMod - Build + Install
echo =============================================

:: Auto-detect the _Data\Managed folder (handles any exe name)
set MANAGED_DIR=
for /d %%D in ("%GAME_DIR%\*_Data") do (
    if exist "%%D\Managed\UnityEngine.CoreModule.dll" (
        set MANAGED_DIR=%%D\Managed
    )
)

if "!MANAGED_DIR!"=="" (
    echo ERROR: Could not find the game's Managed folder under:
    echo   %GAME_DIR%\*_Data\Managed\
    echo Make sure the game path is correct in this script.
    pause
    exit /b 1
)

echo Found Managed folder:
echo   !MANAGED_DIR!

:: Build, passing the detected Managed path into MSBuild
echo.
echo [1/2] Building mod...
dotnet build "%PROJECT_DIR%MaxPlayersMod.csproj" -c Release ^
    -p:ManagedDir="!MANAGED_DIR!" ^
    -p:GameDir="%GAME_DIR%"

if errorlevel 1 (
    echo.
    echo ERROR: Build failed. See output above for details.
    pause
    exit /b 1
)

:: Copy DLL
echo.
echo [2/2] Copying MaxPlayersMod.dll to BepInEx/plugins...
if not exist "%PLUGINS_DIR%" mkdir "%PLUGINS_DIR%"
copy /Y "%PROJECT_DIR%bin\Release\net472\MaxPlayersMod.dll" "%PLUGINS_DIR%\MaxPlayersMod.dll"
if errorlevel 1 (
    echo ERROR: Failed to copy DLL. Is the game running?
    pause
    exit /b 1
)

echo.
echo Done! MaxPlayersMod.dll installed to:
echo   %PLUGINS_DIR%\MaxPlayersMod.dll
echo.
echo Launch the game and check BepInEx\LogOutput.log to confirm the patch applied.
pause
