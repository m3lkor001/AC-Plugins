# ACGodot plugins

*Hand-written from the source. The authority is `src/Plugins/PluginHost.cs` in ACGodot's source zip (`source/ACGodot-source.zip`); everything below is in that file.*

## How a plugin loads

- A plugin is a .NET DLL in its own folder: `plugins/<Name>/<Name>.dll`, beside the game. ACGodot loads each one when the world is up.
- `plugins/plugins.json` lists the plugins switched **off** (`"disabled"`); changes apply from the next start. Options > Plugins in the game, and the launcher, edit it.
- Each plugin lives in its own *collectible* load context, so a new copy of the DLL replaces the old one **while the game runs** (hot reload). The game's own assemblies (ACGodot, Godot, ImGui) and the shared library folder `plugins/lib` are shared by every plugin and never unloaded.
- A plugin implements `IPlugin` (`Name`, `Start(PluginHost host)`, `Stop()`). Optional interfaces:
  - `IReloadable.StopForReload()` - stop for a hot reload without telling others the character logged off.
  - `IBotSwitches` - on/off features, routes and a status line the phone app can drive (MelkTank uses it).
  - `IDebugSwitches` - logging switches shown in Options > Plugins > Debug.

## What `PluginHost` gives a plugin

- **Events:** `ChatLine` (text and kind), `Killed`, `ServerKilled`, `Tick` (every frame), `CommandTyped` (offered a `/command` before the game sees it: return true to take it), and `ImGuiRender` (draw ImGui windows each frame).
- **The world:** `Combat`, `Objects` (creatures, items, corpses), `Player`, `Magic`, `Net` (the server connection, null offline; `OnServer`), the server name / key (`ServerName`, `ServerKey`: `InfiniteLeaftide`, `DreamWeave`...), `DatDir`.
- **Doing things:** `Type(line)` runs a chat line as if typed; `Quit`, `LogoutQuit`; `ClearShot` and `ShotSpots` (line-of-fire checks); `OpenPack`.
- **Map and arrow:** `PointArrow`, `ClearArrow`, `ShowOnMap`, `MarkOnMap`, `MapPoints`, `ShowDungeonMap`, `ShowDungeonMapAt`, `CoordsWanted`.
- **Text:** a plugin's text goes to chat window 5 ("Plugins"); a plugin can register its own chat commands.

## The Decal / UtilityBelt stand-in

Plugins written for retail Decal run in ACGodot through **DecalShim** (`plugins/lib`, `ACGodot.DecalShim.dll`): it provides the parts of the Decal and UtilityBelt APIs those plugins use, backed by the ACGodot client. It is not a full Decal; what's there is what MelkTank and MelksQB needed, plus what other plugins asked for. Its source is `source/DecalShim-source.zip`.

Practical differences from retail:

- No Virindi View Service windows: plugin windows are drawn with ImGui. MelkTank and MelksQB draw ImGui in both clients.
- `Decal.Adapter` calls are mapped onto ACGodot's own objects; behaviour the server decides (a refused equip, a full pack) reaches the plugin as it would in retail, and where ACGodot differs a note is in [How-It-Works.md](How-It-Works.md).
- Plugin code that calls a **newer** ACGodot member than the player's client has will fail on an older client. Plugins here call such members through a fallback, so an older client keeps working; if you write one, do the same.
