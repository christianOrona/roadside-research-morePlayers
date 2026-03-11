# MaxPlayersMod

A [BepInEx 6](https://github.com/BepInEx/BepInEx) mod for **Roadside Research** that raises the multiplayer lobby limit from the default to **12 players**.

## Requirements

- [BepInEx 6 (IL2CPP)](https://github.com/BepInEx/BepInEx) installed for Roadside Research
- .NET 6.0 Runtime

## Installation

1. Download `MaxPlayersMod.dll` from the [Releases](../../releases) page.
2. Place it in your game's `BepInEx/plugins/` folder:
   ```
   Roadside Research/BepInEx/plugins/MaxPlayersMod.dll
   ```
3. Launch the game. The mod loads automatically.

## What It Does

Intercepts `FusionConnection.LaunchAsMultiplayer()` using a Harmony prefix patch and sets `MaxPlayers` to `12` before the lobby is created. This happens every time you host a multiplayer session, with no changes to game files.

## Building from Source

**Prerequisites:** .NET 8 SDK, BepInEx 6 installed in the game directory.

1. Clone the repo.
2. Open `MaxPlayersMod.csproj` and update `GameDir` to your game's install path:
   ```xml
   <GameDir>C:\Path\To\Roadside Research</GameDir>
   ```
3. Build:
   ```
   dotnet build -c Release
   ```
4. Output: `bin/Release/net6.0/MaxPlayersMod.dll`

## Version

`1.0.0` — initial release
