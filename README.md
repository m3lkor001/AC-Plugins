# AC-Plugins

Asheron's Call plugins, clients and tools, packaged. Each zip unpacks to a folder of its own. The plugins work in either
client (each has a retail zip and an ACGodot zip); the clients and MelkTank Remote are in `Linux/` and `Windows/`; the
sources are in `source/`. Each zip has a README inside with its own install steps.

## Installing (the easy way)

Download one file and run it. It asks whether you play Asheron's Call with Decal or ACGodot, then gets and sets up
everything: the ACGodot Launcher and phone service, MelkTank and MelksQB, MelksQB's dungeon maps and the settings files
below. For Decal it also adds the plugins to Decal's list (Windows asks for an admin's OK once). Run it again any time to
repair an install; your settings, profiles and routes are kept.

| | |
|---|---|
| **Windows** | [`Install/Install-MelkTank.bat`](Install/Install-MelkTank.bat) - open it, click **Download raw file**, then double-click it (Windows may ask whether to run it: More info > Run anyway). Nothing else to install first - it brings its own Python |
| **Linux** | [`Install/install-melktank.sh`](Install/install-melktank.sh) - download it, then run `bash install-melktank.sh` in a terminal |

What it can't install for you, it tells you about and opens the download page:

- **Asheron's Call with Decal**: Asheron's Call, **Decal** 2.9.8 or newer, **UtilityBelt** and .NET Framework 4.8 (on
  Linux, in your Wine prefix)
- **ACGodot**: the AC data files (`client_portal.dat` ...) and the **.NET 10 runtime**. Godot is downloaded for you

Afterwards the launcher's **Setup checklist** (it opens by itself while anything is missing, and from Settings) shows
what's ticked and has a button for whatever isn't. Updates come through Settings > Updates.

**Documentation** (settings, `/mt` commands, meta conditions, actions and expressions, the ACGodot plugin API, how to report a problem, the changelog) is in [`Docs/`](Docs/README.md).

The rest of this page is for installing things one at a time by hand.

## Plugins

| Package | What |
|---|---|
| `MelkTank-Retail.zip` | MelkTank for the retail client (Decal): `MelkTank.dll` (the loader - add this one in Decal) and `MelkTankCore.dll` |
| `MelkTank-ACGodot.zip` | MelkTank for ACGodot (`plugins/MelksTank`) - works in ACGodot on Linux and Windows |
| `MelksQB-Retail.zip` | MelksQB quest tracker for the retail client: `MelksQuestTracker.dll` (the loader - add this one in Decal) and `MelksQuestTrackerCore.dll`, with the quest database and travel data |
| `MelksQB-ACGodot.zip` | MelksQB for ACGodot (`plugins/MelksQB`), with the quest database and travel data |
| `MelksQB_Maps1.zip`, `MelksQB_Maps2.zip` | MelksQB's dungeon map pictures (its `Maps` folder, in two parts) - for either client |
| `LootEditor.zip` | The MelkTank loot editor, outside the game (Linux and Windows) |

MelkTank replaces Virindi Tank (combat, navigation, metas, looting, buffs, pets, crafting, vendoring, bounties). MelksQB
tracks quests and quest flags, and finds the fastest way anywhere by portals, gems and recalls.

### Installing a retail plugin (Decal)

You need Decal (2.9.8 or newer), **UtilityBelt** (both plugins draw their windows through it) and .NET Framework 4.8.

1. Right-click the zip > Properties > tick **Unblock**, *then* unzip it into your Decal plugins folder (not OneDrive,
   Documents or Downloads). Unblocking one DLL after unzipping isn't enough.
2. Run **Decal as administrator**, click **Add** and pick the **loader**: `MelkTank.dll` or `MelksQuestTracker.dll`.
   The `...Core.dll` files are loaded by the loaders - picking one of those in Decal gives "Failed to register".

### Installing an ACGodot plugin

The Windows ACGodot download already has MelkTank and MelksQB in it. Otherwise unzip the plugin into ACGodot's `plugins`
folder and start ACGodot; it loads what's there.

## Clients and tools

| Package | What |
|---|---|
| `Linux/ACGodot-Client.zip` | ACGodot, the Godot-based AC client, for Linux (needs Godot 4.7.2 .NET and the .NET 10 runtime). Add the plugins from their ACGodot zips |
| `Windows/ACGodotWin-Client.zip` | ACGodot for Windows, with MelkTank and MelksQB included: `Start ACGodot.bat` fetches Godot the first time (see `README-Windows.md` inside) |
| `Linux/MelkTankRemote.zip` | MelkTank Remote for Linux: the ACGodot Launcher, the phone service and the Android app |
| `Windows/MelkTankRemote_Windows-<version>.zip` | MelkTank Remote for Windows, for Asheron's Call with Decal |
| `Windows/MelkTankRemote_Windows_ACGodot-<version>.zip` | MelkTank Remote for Windows, for ACGodot |

## Sources

`source/` holds each one's source as a zip: `MelkTank-source.zip` and `MelksQB-source.zip` (one source each, building both
the retail and the ACGodot version), `ACGodot-source.zip` and `ACGodotWin-source.zip`, `DecalShim-source.zip` (the layer
that lets Decal-style plugins run in ACGodot), `MelkTankRemote-source.zip` and `MelkTankRemote_Windows-source.zip`, and
`LootEditor-source.zip`.

## Updated Settings Files

Data files that save you typing it all in yourself: monster info, dungeon and zone names, portals and travel points, the
quest database. Copy each one into your plugin folder at the place shown, replacing the file that's there. Close the game
first, because the plugins save over some of these files while running. If you've added entries of your own, back up
your copy first.

The plugin folder is `plugins/MelksTank` or `plugins/MelksQB` inside ACGodot, or the `MelksTank` / `MelksQB` folder you
unzipped for Decal. The places are the same in both.

### MelkTank (`MelksTank` folder)

| File | Goes in | What it does |
|---|---|---|
| `MelkTank_MonsterDb.txt` | `Settings/` | The monster database: weaknesses, resistances and notes for each monster, shown in the Monster DB tab |
| `vtank_gameinfo.txt` | `Profiles/Monsters/` | The VTank game info: monster species, damage-type overrides, spell cooldowns and healing kits. Plain text you can edit; MelkTank picks up changes within about 10 seconds |
| `MelkTank_Monsters.xml` | `Settings/` | A starter monster list for characters that don't have one of their own yet |
| `MelkTank_Locations.xml` | `Settings/` | Dungeon names by landblock, so dungeons show their name instead of a number |
| `MelkTank_ZoneLandblocks.txt` | `Settings/` | Which landblocks belong to which hunting zone, used by the bounty tracker |
| `MelkTank_NavPresets.xml` | `Settings/` | Ready-made blocks of nav steps (like "Mob Pack") you can drop into a route |
| `MelkTank_SpellWords.txt` | `Settings/` | The words of spell incantations, so chat sorts them as combat instead of normal chat |

### MelksQB (`MelksQB` folder)

| File | Goes in | What it does |
|---|---|---|
| `QuestDatabase.xml` | (the folder itself) | The quest database: every quest, its QB flags, timers and wiki link (the newest copy - the plugin zips have it too) |
| `locations.xml` | `Travel/` | The full list of towns, portals and places used by the map and auto-travel |
| `MQT_Travel.xml` | (the folder itself) | What MelksQB has learned in the game: portals seen or used and where recalls, gems and commands take you |
| `MQT_PortalBots.xml` | (the folder itself) | Portal bots: who to send a tell to and which portal they open |
| `MQT_NewFlags.xml` | (the folder itself) | Quest flags seen in the game, for the Edit Quest tab to pick from |
| `MelksQB Travel.mtnav` | `Travel/` | The last route auto-travel built |
| `MelksQB Travel (shown).mtnav` | `Travel/` | The route drawn on the map for that trip |
