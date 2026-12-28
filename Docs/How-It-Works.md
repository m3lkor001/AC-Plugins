# Good to know

Things that look like bugs but are by design, and where things live. *Hand-written: tell us if anything here is out of date.*

## Where settings and data live

- **Settings are per character, per server** (`Settings/<Character>/`). A new character starts from the defaults in [Settings.md](Settings.md). Other characters' settings are never touched by a change you make on one.
- **Learned data is per server**: monster info, dungeon names, ranges and travel points are kept in `Servers/<ServerName>/` inside the plugin folder (for example `Servers/DreamWeave/`, `Servers/InfiniteLeaftide/`). The files published under *Updated Settings Files* are copies of those, named `<server>__<file>`.
- **Profiles** (loot, monsters, vendor, navs, metas) are shared by all your characters, under `Profiles/`.
- A running character's settings can be changed from outside only through the *Live* file / the phone app; editing the saved file of a character that's logged in is overwritten when it next saves. Close the game first.

## Plugins and updates

- The plugins **hot-reload**: a new MelkTank or MelksQB build replaces the old one in a running ACGodot, no restart. A change to the **client** itself (ACGodot) needs a restart of the game.
- Because of that, a new plugin can run in a client that's a few builds behind. If something a newer plugin needs isn't in your client, that part is skipped instead of crashing. Update both when a note says so.
- **Debug switches only control logging.** They never change behaviour.

## The two servers

- **Chat wording differs.** Infinite Leaftide marks your pet's hits with `[Pet]`; DreamWeave says `<Your name>'s <pet> hits <monster> for N damage!`. MelkTank and ACGodot read both. A line that looks uncoloured or uncounted on one server usually means the other server's wording hasn't been added: report the exact line.
- **Spell levels.** Some servers offer every level of a spell; the *Level 1 drain* / *Level 1 void* options pick the fast first level instead of the strongest.
- **DreamWeave-only tabs** (Mule, Market, Tinkering, Threads, Abilities) appear only when you're on that server.

## Combat

- **Top off.** *Heal with kit below %* is the emergency line. *Top off* (Settings > Healing) is a second, higher line: while health is between the two, MelkTank tops it up by drain (a fast Drain Health Other on the monster you're fighting), a heal spell, or a kit/potion. It's off by default, and with *Drain* chosen it doesn't matter whether *Drain Health* is ticked on the Monsters tab. Drain needs a monster in reach (9.5 m), above 25% health, not already resisting the drain, and you need to know the spell.
- **Debuffs first.** Before attacking, MelkTank casts the debuffs ticked for that monster. The top-off drain goes ahead of them when your health is in its window.
- **Pets.** Pet damage is counted and coloured as pet damage, not as a damage-over-time effect, in the stats.

## Items

- **A full pack.** Taking a weapon or ammo off into a full pack: the server puts it back in your main pack without a message, which looked like the item vanishing. ACGodot now checks for room first and leaves the item on, with a chat line, if every pack is full.
- **Unknown scrolls.** With *Loot unknown scrolls* on, *Only one of each* (default on) skips a scroll for a spell you don't know when you already carry one, or picked one up in the last two minutes.
- **Mana siphon** only drains items the looter picked up for that purpose. It never drains your gear, your keep-list items or anything worn.
