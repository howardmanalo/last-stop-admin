# Last Stop - Developer Admin Commands

Server-side Luau admin/testing commands for **Last Stop** in Roblox Studio.

## Setup
1. Place `AdminCommands.server.lua` inside `ServerScriptService` in Roblox Studio.
2. Replace `12345678` in `ADMIN_USER_IDS` with your Roblox User ID.
3. Ensure your Workspace has:
   - A `Zombies` folder containing zombie models with `Humanoid` objects.
   - A `Valuables` folder containing collectible parts/models (optional `IntValue`/`NumberValue` named `Value`).
   - *(Optional)* A `ChestTemplate` model inside `ReplicatedStorage`.

## Commands
| Command | Description |
|---|---|
| `/killzombies` | Sets health to `0` for all zombies in `Workspace.Zombies`. |
| `/collect` | Awards value of all items in `Workspace.Valuables` to `leaderstats.Cash` (or `Coins`) and removes them. |
| `/spawnchest` | Spawns `ReplicatedStorage.ChestTemplate` (or a placeholder part) in front of the player. |
