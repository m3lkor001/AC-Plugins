# Reporting a problem

The more of this a report has, the faster it can be answered. Passwords, account names and anything from `config.json` should **never** be posted: leave them out.

## What to include

1. **Versions.** MelkTank's build number (top of its window, and in the first lines of its debug log), ACGodot's build number if you can find it (the launcher shows its version), and for the retail client the Decal version.
2. **Which game server.** Infinite Leaftide and DreamWeave behave differently in places (chat wording, spell levels, pets, vendors): say which.
3. **Which client.** ACGodot (Linux or Windows) or retail with Decal.
4. **The meta**, if one is running: its name and the **state** it was in.
5. **What you expected, and what happened instead.** One sentence each is plenty.
6. **A few log lines around the time** (below), about 10 before and 10 after.
7. **The setting involved**, if you know it: the name from [Settings.md](Settings.md) and what it was set to (`/mt get <part of the name>` shows it).

## Where the logs are

MelkTank keeps one folder per character inside its own folder (`plugins/MelksTank` in ACGodot, the `MelksTank` folder you unzipped for Decal):

- `Logs/<Character>/MelkTank_debug_<Server>-<Character>.txt` - what the combat, nav, loot and vendor code did, a line at a time, with the time. Turn it on first with **Options > Plugins > Debug > Debug log** in ACGodot (or tick *Debug log* in MelkTank's settings). It only switches logging; it doesn't change how anything behaves.
- `Settings/<Character>/` - that character's saved settings.

For ACGodot itself: `logs/<Character>/warnings.txt` (engine warnings) and `logs/<Character>/hitches.txt` (frames that took over 50 ms, and which part was slow) are inside the game's folder. For a crash or a freeze, the end of those two is the most useful thing to send.

`/mt why` (and `/mt why <rule>`) tells you in chat why MelkTank did, or didn't, do something with a monster or item; it's worth pasting that too.

## What not to send

- `config.json` or anything from the launcher's login list.
- Whole settings files that contain account or character lists you'd rather not share: the line or two that matters is enough.
- Screenshots that show the login screen.
