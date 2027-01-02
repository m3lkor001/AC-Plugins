# Changelog

Newest first. Generated from the changelog the in-game 'what's new' list uses.

## 2027-01-02 - Spell Bars tab, pets on the DreamWeave radar, second weapon by drag, no double debuffs
*Builds: ACGodot 1182, MelkTank 1237, MelksQB 93, Remote 2.42*

**Added**
- MelkTank: a Spell Bars tab in Settings. Save all your spell bars as a named set, or one bar by itself, and load them back later, all at once or into any one bar. Clear one bar or all of them; Undo takes back the last load or clear. The saved sets are shared by all your characters.
- DreamWeave: pets and mules are shown on the radar, in the pets' colour.
- MelkTank (DreamWeave): a vulnerability your pet, your mule or another player already put on the monster isn't cast again (Debuffs / DoTs, 'Skip vulns already on it', on by default).
- MelkTank (DreamWeave): Frenzy fills up hit by hit, and Killer Instinct has its own orbs. The displays over your head can be moved left and right, and only show for abilities you have learned.
- MelkTank (DreamWeave): clicking a class ability fills its name into the server command box, in the short form the server wants.

**Fixed**
- A second weapon can be dragged onto the off hand slot.
- Single slashes, thrusts and backhands show their swing.
- A boss that starts out friendly and turns hostile gets its health bar.
- Players' mule vaults are no longer put on the world map as vendors.
- MelkTank: with 'Bolts instead of arcs' off, arcs are cast on DreamWeave; the strongest spell picked could be a bolt.
- MelkTank (DreamWeave): damage over time that Nether Bloom spreads to another monster is counted as being on it, so it isn't cast again straight away.
- MelkTank: mule buffs use level 8 spells when you know them, and are cast again when they fizzle or don't land.
- MelkTank: after turning to another facet your class abilities are read again.
- MelkTank: the Items pop-up is as tall as its list, without a scroll bar.

## 2027-01-01 - Infinite Leaftide storage and strongboxes, Ctrl / Shift click with chests, settings that follow the character, corrected skill numbers
*Builds: ACGodot 1161, MelkTank 1220, MelksQB 91, Remote 2.42*

**Added**
- Infinite Leaftide account storage: the Storage pack is shown last in the pack column, with its strongboxes inside. Double-click a strongbox to open it like a chest, or drop things on one. What is in storage doesn't count as carried, and looting and the plugins leave it alone.
- With a chest or strongbox open, Ctrl+click moves that one thing in or out, and Shift+click moves everything of the same kind, from any pack. On corpses the clicks only take things out.
- Window places and key bindings are now those of the character you pick at the character screen, not the one the game was started with.
- MelkTank: two checkboxes to have pets (Main page, Pet Options) or your mule (Mule page) out before a fight starts. The fight waits 8 seconds at most.

**Fixed**
- Skill numbers match the server: trained skills read 5 too high, so an item could look wieldable when the server refused it. Base skills now include the specialized bonus and the all-skills aura.
- Switching character at the character screen now loads that character's MelkTank and MelksQB settings; before, the second character played on the first one's and saved over them.
- Doors the server makes as creatures (Xi Ru's Sanctum, the Bandit Hideout bookcase, the Sealed Doors) open on screen.
- Weakened Blood on monster plates has its own name and icon, and stays up when it is renewed.
- Your mule's hits are no longer coloured as kills in chat, and the "Role: ... Element: ..." line no longer keeps appearing.
- No crouch when taking things out of a strongbox.

## 2026-12-31 - Class ability stacks on screen, mule role / element / look, Weakened Blood on plates, DreamWeave levels past 275
*Builds: ACGodot 1148, MelkTank 1217, MelksQB 90, Remote 2.42*

**Added**
- Class ability stacks and charges on screen (DreamWeave): on the Classes page, Sanguine Reserve, Mana Rush, Frenzy, Resonance, Spellsurge and Kinetic Charge each get a tick, a colour with its opacity, a place (over your head in a half circle, or a column left or right of you) and sliders for distance and height. Blood Charges are orbs; the rest are segmented bars. Blood Charges are exact; Mana Rush is counted from your casts and set by the server's peak and fade lines; the others show empty or full.
- MelkTank Mule page: Role and Element drop-downs (read quietly when the page opens), and a Look drop-down of your finished Beast Effigies with their levels and a Set button (in the marketplace only). Beast Effigies read Kills Until Ready, green at 50.
- Weakened Blood (Blood Mage) shows on monster plates for its 20 seconds.
- MelkTank Classes tab: hovering an ability shows the DreamWeave planner's text, its ranks and limits, and the skill that affects it with the rate it gives for that skill's training (untrained red, trained yellow, specialized green).
- DreamWeave levels past 275: the XP bar and level numbers follow the server's own rule for levels beyond its chart.
- MelkTank Items: a 'Salvage them now' button for the waiting list; Salvage now also takes pack items the loot profile marks Salvage. Dispel can cast Nullify or Eradicate when you have no dispel item. Character panel: spell total beside the number.
- Loot rule 'empty pack slots' counts all your packs, not only the main one.

**Fixed**
- Salvage no longer tries to salvage a hammer that has uses, or merge it as a partial bag; auto salvage closes the Ust window; the Ust in a side pack is found; /mt autosalvage and /mt salvagenow work.
- Classes tab: the Buy button now buys one-rank abilities such as Summon 2x, and the earned points figure is right when nothing is learned yet.
- An item taken from the vault or mule no longer shows (unknown item) for several seconds; using a thing just out of reach no longer loops.
- Not known filter no longer lists Spirit Drinker Self; buff order puts Life Magic Mastery before the regens.

## 2026-12-30 - Ctrl and Shift click into the Ust and vendors, a Not known filter for crafting spells, and salvage and vendor fixes
*Builds: ACGodot 1136, MelkTank 1194, MelksQB 90, Remote 2.42*

**Added**
- Ctrl+click on a pack item puts it into the open Salvage window or vendor's sell row (or takes it off again); Shift+click puts in every item of the same kind from the main pack and all bags - every glyph, scroll, ink or quill of the family, or all salvage of one material (only part-used bags go in the Ust). The phone app's tap menu has both (phone app 2.42).
- MelkTank Crafting: a "Not known" checkbox for the Spell lists (War, Item, Life, Creature, Void) shows only the spells you haven't learned yet. Aura scrolls and Spirit Drinker Self are matched to the spell they teach.

**Fixed**
- The vendor window no longer flashes or jumps its scroll bar on long lists: it is only drawn again when something shown changes, and picking a ware keeps the list and its scroll where they are. The mule's Sell list also stays scrolled where you left it.
- Chest and corpse Salvage buttons now follow your pack: Salvage now lights up as the taken items arrive, a run cut short by a full pack no longer leaves Salvage All stuck, and a salvage the server didn't do keeps its list so Salvage now can retry it.
- MelkTank Buffs: after a death the full rebuff is skipped when your spells are still on you (Enduring Enchantment is not always told to the plugin).

## 2026-12-30 - Adviser: weapons, rotation and who does what
*Builds: ACGodot 1092, MelkTank 1188, MelksQB 86, Remote 2.42*

**Added**
- MelkTank Adviser: the combat report now lists the weapons in hand and the spells ticked for each monster row (debuffs in cast order, then attacks), and which spells went on which mob.
- MelkTank Adviser: the report notes when the weapons in hand or the default row's rotation change and shows each stretch separately (damage per fighting minute, pets, casts, resists, fizzles), so two wands or two rotations can be compared.
- MelkTank Adviser: the combat mule's damage is shown apart from the summoned pet's, in the per-minute figures, the Pets list and each stretch.

## 2026-12-30 - Salvage between casts, partial bags combined, "What was sent" for the Adviser, and the new UI's pop-ups
*Builds: ACGodot 1092, MelkTank 1186, MelksQB 86, Remote 2.42*

**Added**
- MelkTank: the Adviser panel and the phone app show what each Adviser button looked at and when it was asked, with a "What was sent" link that opens the full report in a text window (phone app 2.42).
- MelkTank: auto salvage now runs between casts once items have waited about 20 seconds, and the "partial bags" option combines part-used bags of the same material even when no items are waiting.
- MelkTank in the new UI: the Tracking > Items pop-up and the Bounty pop-up (Infinite Leaftide) are panels of their own again, and the Items panel resizes to fit what is ticked.
- MelkTank in the new UI: "Show the mini control window" and /mtank mini open and shut the Control panel (the rail button sets it back), and /mtank mini reset puts the panel back where it first opens.

**Fixed**
- MelkTank Adviser: it no longer recommends the opposite of what the fights show - Debuff All First only when pets are wasting about every second cast, never turning Cast Early off, healing changes only when the fight cost something, and an easy area now suggests moving on first.
- Dragging the main pack onto the Salvage window now adds only what is directly in the main pack: salvageable items and every part-used bag of salvage, not one of each kind.
- Spell projectiles the server shows standing still (stuck Whirling Blades on Infinite Leaftide) are no longer drawn, which had left a column of blue lightning on the floor.

## 2026-12-30 - Salvage All on chests and corpses, a resizable Salvage window, and the pack items that went missing from view
*Builds: ACGodot 1087, MelkTank 1177, MelksQB 86, Remote 2.41*

**Added**
- Chests and corpses: a Salvage All button loots everything salvageable (and gems) and puts only those items into the Ust - the ones in the chest when you press it. A Salvage now button salvages what you've picked up so far, for when there's little room. Part-used salvage bags of the same materials are added too.
- The Salvage window can be resized, Ctrl+click on a pack item adds it to the window, and dragging a bag onto it (the main pack too) adds everything salvageable in that bag.
- MelkTank: restock starts at once during a hunt or patrol - the moment burden is over the limit, and between casts when supplies are low or the packs are full - instead of waiting for a quiet moment in fast spawns.

**Fixed**
- Stacks or ground items the server refused only because it was busy ("You're too busy!") are no longer dropped from your pack list: they were still in the server's pack, which then counted as fuller than it looked ("Unable to put ... into container" while the packs looked half empty) and showed up again at the next login.
- Anything the server puts in your pack without describing it now shows as "(unknown item)" and is looked up, instead of being missing from the list.
- MelkTank on DreamWeave: the Pets pop-up no longer shows the mule as out after the server says you have none, and the mule is no longer sent away again for a minute after it has gone.

## 2026-12-29 - Combat advice from the Adviser, a support zip, pack fill bars, restock when the game says the packs are full, more landblock names
*Builds: ACGodot 1069, MelkTank 1165, MelksQB 86, Remote 2.41*

**Added**
- Character Information shows your last corpse, with a link to click: coordinates or the dungeon's name, an arrow or MelkTank's directions. On DreamWeave it is where the server put it; on the other servers, what MelkTank kept.
- MelkTank on DreamWeave: buttons for the server's own commands - Threads (Thread Cache, Thread status, lower a Knot), the Fellowship panel (details, invite or join by landblock, join password, close, leech prevention), Pets > Summons (summon and damage-line switches, bring them to me), Market (your listings, history, vault, list and take down) and Classes (/abilities points, info, enhanced, unlearn, buy points).
- Phone app 2.40: more pull-out key panels on the PC screen page - the arrow keys and the full number pad on the right edge (a little below and above W A S D), M N B I C and R F T at the bottom left, and a ~ key beside W.
- MelksQB: the Bonk Bats quest (Infinite Leaftide) is in the quest database, with the six bats' damage, where the Wiffle Ball Bat comes from and a stamp for each level.
- MelkTank Adviser: after-combat recommendations. Session > Adviser has Last 10 minutes, Last hour and This session buttons; the adviser looks at the fights (damage by spell, cast timing, switching between mobs, what the pets did, damage taken, healing, deaths) and recommends changes to healing, attack settings, spell timing and pet targeting. Recommendations only - nothing is changed for you.
- Phone app 2.41: the same three combat advice buttons on the Adviser page.
- Options > Plugins > Debug: 'Collect logs for support' makes a zip of the logs, system details and (optionally) the plugin settings in the game's support folder, to send when something goes wrong. Passwords and tokens are left out; nothing is uploaded.
- Pack icons show how full each pack is: an upright bar on the right, green under 60%, yellow up to 95%, red above (the classic panel's bars use the same colours).
- MelkTank and MelksQB: about 540 more dungeon names in the landblock list.
- The new interface now closes the old plugin windows (the MelkTank and MelksQB windows, the pop-ups and bars): none flash up at login any more, and the Windows-at-login setting isn't needed for them. Hotkeys, the maps, the item window and the portal gem bar can still be opened.
- Pop-outs (Pets, Day/Night and the others) come back at login: opening one from the left rail counts as turning it on, and /saveui and /loadui save and restore which are open.
- MelkTank on DreamWeave: Restock when overburdened (Nav > Restock) sends you to restock when your burden passes a percentage you choose.

**Fixed**
- Skills, attributes and vitals: the price of the next rank now follows what the server has already taken, so a skill you've raised to the last rank stays raised instead of coming back to be paid again.
- Item icons (underlay, overlay and the icon itself) change as the server changes them, without relogging.
- Every message and game event in the server protocol list is now read instead of being logged as unknown (property changes and removals, positions, boot and ban notices, and more).
- MelkTank: the trip back to a hunt or patrol area always fights on the way, even when auto travel is set not to.
- MelkTank: a hunt whose Getting there landblock isn't where it is hunted no longer sends you on a new trip every few seconds - after three tries it waits ten minutes.
- MelkTank: after a death where nothing was lost, the empty corpse is no longer kept as one to go back for.
- MelkTank on DreamWeave: the Fellowship panel's Landblock now and Leave buttons send the commands the server has (addlandblock, quit).
- Your own melee swing is always seen: when the blow the server picks isn't one your character has in the stance taken from the weapon, the server's stance is used, or a blow of your own - and the mismatch is noted in the character's warnings log.
- MelkTank: when the game answers a pick-up with 'Unable to put ... into container' the packs now count as full - looting pauses and a restock trip starts.
- MelkTank on DreamWeave: the mule is no longer called again while it is already out (no more 'Your mule is in combat. You can summon it again...' every time a pet is summoned in a fight).
- MelkTank Adviser: places where loot is sold and supplies bought (the marketplace) are no longer reported as losses or advised against.
- Three place names in the travel list: Saadia's Retreat, Thieves' Den and Hollow Lair near Lytelthorpe.
- Inventory on DreamWeave: when the server says the main pack is full, the game learns its real room, and pick-ups from the ground, corpses and chests go into another pack instead of being refused.
- MelkTank Adviser: it reads the settings reference, your goals and build notes, and vitae; moving to the next mob after a kill is no longer counted as switching; and it no longer recommends PrimeFocus or turning CastEarly off to reduce fizzles.

## 2026-12-28 - Floating damage numbers, volume sliders, the game's own cursor, and more of what the server directs shown as it says
*Builds: ACGodot 1051, MelkTank 1155, MelksQB 85, Remote 2.39*

**Added**
- Floating damage numbers over targets and over you: your damage, your pets' (in the chat's pet damage color), damage taken, damage and healing over time, healing, evades and resists, kills; critical hits bigger. Options > Character > Damage numbers has switches for each kind, position, direction, distance, time, size and colors, and a button that shows examples.
- Sound section at the top of Options > Character: sliders for all sound, effects, ambient and interface, with the sound check boxes moved there from Display.
- Cursor section under it: use the game's own cursor, sized from 100% to 300%, in a color you pick. Off, your desktop's cursor is used as before.
- Event fog and sounds sent by the server (colored fog, howls, thunder) are shown and heard.

**Fixed**
- Your own sounds the server sends (gear put on, bow drawn and released, blows) are now heard.
- Your melee swing is the one the server says you made, at its speed, instead of a guess.
- NPCs and creatures told to walk now walk, and turn to face the way they're told to at the end.
- Changing gear no longer makes other characters start their movement over.
- Doors swing and sound when the server moves them.
- The purple effect shows when something hides or appears.
- Arrows point along their flight, and thrown weapons tumble.
- Radar and map dots use the server's color and rules for what has a dot (a color you've picked yourself still wins).
- Magic item icons: the blue outline we added is gone; icons show the effect the server gives the item, as the original game does.
- An item's icon effect, its dot and lights change as the server changes them.

## 2026-12-22 - Patrol levels follow the kill task in progress, a Combat box for patrols, travel no longer loops at a portal it can't use, a live view of the PC on the phone
*Builds: ACGodot 1047, MelkTank 1155, MelksQB 85, Remote 2.39*

**Added**
- Routes, when stuck: if what the route is set to do (keep trying, combat on, back up) leaves it stuck at the same point again, it tries other ways in turn - round what's in the way, a jump, a step to each side - then waits a minute and starts over. 'Start the route over' and 'Skip that point' work as before.
- Patrol a dungeon: portals are walked round. Where there's no room to pass one, that doorway is left out until the next lap; monsters standing at a portal are left for 2 minutes.
- DreamWeave: Patrol a dungeon is off in Threads. Started in one, it says so and turns Nav off.
- Salvage tab: the chance of every tinker before you start. Each item in the list shows the chance of everything going on and its worst step; point at it for each step with the bag it would use. Worked out by the game's own sum from your skill, the item's and the bag's workmanship and the tinkers so far; the few salvages of a server's own say 'not known'. The game's question still has the last word, and the log says so when the two differ.
- Salvage tab: 'Save the good bags' - uses the lowest-workmanship bag that still has the chance you set (99% to start with) instead of always the best one. Off to start with.
- Options > Video: 'Light as the game's' (on). Rooms no longer take sunlight through the rock, nights and dusk are as dark as the game's, midday isn't washed out, and lamps are stronger pools with an edge. 'Dungeon light' sets how light a dungeon is away from its lamps (45%; the game's own is 20%). Untick it for how it was before.
- Loot rules: VTank's buffed damage rules (median, missile, tinkered, tinkered target melee) and, in ACGodot, its armor colour rules now work - they never matched before. The buffed number and decimal rules count the item's own cantrips, as VTank does.
- Patrol a dungeon: block passages by hand. With 'Show route' on (or the patrol running), right-click a purple line on the map's dungeon view > 'Patrol: block this passage'. The patrol never goes down it, and rooms only reachable past it are left out. Blocked passages are red; right-click one > 'Patrol: use this passage again'. Kept per character (/mtank patrol blocks, /mtank patrol unblock all).
- Patrol a dungeon: a 'Show route' button (beside 'Show the patrol path on the map') - draws the rooms the patrol would walk from where you stand on the map's dungeon view, with the patrol off. Purple: it will walk it; grey: left out (short dead ends, other levels). Click again to hide.
- Hunting an area, Alert monsters: 'Go outside the area for an alert' - an alert outside the hunt area (and past its landblock) is gone after too, up to 300 m away and out of the avoid zones, fought on the way as the Alert option says (straight there, or fighting on the way). Afterwards the hunt walks back into the area as it usually does (with 'Combat off while roaming' as set), and the trip to the area isn't started for a short way out.
- Hunting an area: 'Close in on a group's highest priority first' (Hunting options, on by default). Running in to a group with combat on, the fight started on the first monster in range; now, if a monster in the group has a higher priority on your Monsters list and is just out of range, it keeps closing in on that one first (up to 20 s, combat held; it still fights if your health is under the 'fight anyway' number) instead of starting on the nearer ones and having to run again.
- Hunting an area: 'Alert monsters' (Nav > Routes > Hunting options) - monsters whose row on the Monsters list has Alert ticked are put first. 'Go straight there': it runs to the nearest alert (up to 300 m, inside the area, out of the avoid zones) with combat off all the way in, fighting it once within the fight distance (or anything, if health falls under the 'fight anyway' number). 'Go there, fighting on the way': it heads for the alert but fights what's in range as it goes. 'Like any other monster' is as before.
- Hunt area (Nav > Routes): 'Show it on the map' draws the picked area (circle or outline, avoid zones) on the map any time - to set it up before hunting - and 'Landblock lines on the map' draws the landblock edges (192 m squares, named in hex when zoomed in) and outlines the landblock the area is in, so you can see a hunt circle against the edge. ACGodot's map.
- MelkTank DreamWeave > Mule: the mule's XP an hour over the last 10 and the last 60 minutes (shown from a minute's data on), and the time to its next level at each pace, just below Monster kills. It asks /mule status quietly every 20 s while the mule is out (and a minute after), and counts the drop in the XP it still needs. The figures are worked out every 5 seconds.
- Camera: Map View (number pad Enter) now goes straight overhead and right up (1000 m); number pad 5 (Overhead View) goes straight down from the old Enter height (25 m). The camera's furthest distance grows as you tip it down - 25 m as before looking out, climbing from about 63° down to 1000 m straight down - and tipping it back up brings it back to the usual limit.
- MelkTank Patrol > Levels: the rule is now 'be where the kill task is'. While a ticked level's kill task is in progress, the levels whose task is done or not started are left out; once none is in progress (the count is there - handed in or not) every ticked level is patrolled again. Unticked levels stay out; a level with no flag just follows its tick. The quest list is asked for when the patrol starts and when a kill line shows a task taken since.
- MelkTank Patrol: a Combat box beside Buffing / Looting / Summoning under 'Once it is in the dungeon, have:' (ticked by default, saved with each patrol). The four are now switched only once the character is really in the dungeon, not while it is still waiting to set off.
- MelksQB travel: walks into and out of buildings - round to the door, room to room, down or up a straight staircase - for a portal that stands inside one (Colier Mine is in a cellar). Where it can't plan a way in (stairs that turn, a door high off the ground) it walks as before and the Travel tab's 'Last path' says why.
- MelksQB travel: a portal auto travel couldn't get through is left out of routes for two hours (shown on the Portals list; '/ga forget failed' brings it back). DreamWeave's /dn is a travel command like /tn - use it once and it's learned.
- MelkTank trips ('Find its own way' to the portal): inside a hall or dungeon the walk to the portal goes doorway by doorway on the portal's own floor instead of straight at it - in the Drift Network it goes round the ramp pit in front of The Iron Sill.
- MelkTank Remote 2.34 - PC screen page: a Live switch for a running picture of the PC. Pinch, drag and double-tap to zoom - the PC sends just the part you're looking at, so zoomed-in text stays sharp. The menu picks one monitor or all (for the still screenshot too), the quality, and whether a tap clicks straight away or asks first; holding a finger down gives the full list (right click, double click, drag, click and type).
- MelkTank Remote 2.34: a pull-out key panel on the right edge of the PC screen page with W, A, S, D and Space - a key is held while your finger is on it, two can be held together, and the PC lets it go by itself if the phone stops answering. Keys go to the window that has the keyboard on the PC.
- MelkTank Remote: the phone's loot editor lists the vendor profiles too (Vendor/<server>/<character>/<vendor>).
- MelkTank DreamWeave > Market: the server's player market (acdreamweave.com/Browse) as a tab - the site's search and every one of its filters, the listings (first 200, sorted as you pick) and a listing's full appraisal when you click it. Buying is done on the site: 'Open on the website' opens the listing in your browser.
- Corpse and chest window: a Loot All button - takes everything in the part on show (the container's own things, or the pack of it you have open), one after another; press it again (Stop) to stop.
- MelkTank patrol: after a death it walks back to the room you died in first (fighting what's on the way), loots your corpse, then patrols as usual. Nav > Patrol: 'After a death, go back to my corpse first' (on by default; Looting has to be on).
- MelkTank pets: an essence with no uses left is passed over, and the next best element that has uses is summoned instead.
- ACGodot: when the server logs you out on its own (for example after a burst of lost packets), the game closes after 5 seconds so the launcher can start it again, as it does for a lost connection.
- MelkTank Session > History: what you earned where - time, XP, luminance and pyreals an hour, kills, deaths and loot, by place and by day, kept for good per character.
- MelkTank Session > History also keeps: how the time went (fighting, healing and buffing, looting, moving, idle), loot value an hour, sales, quest rewards, and a list of deaths (what killed you and the room), finished kill tasks and gear changes.
- MelkTank: Session > Adviser - sends the character's History report to a model running on your own PC (any server with the usual chat format: Unsloth, LM Studio, Ollama, llama-server) and shows what it suggests changing. The address is on the page.
- MelkTank: Session > Adviser - loot filter proposals. What each loot rule picks up and what is left on corpses is now recorded; the model can propose switching a rule off or adding a rule that keeps or sells an item by name. Nothing changes until you press Approve (a .bak of the profile is kept, and Undo puts it back).
- MelkTank: Session > Adviser - a "My goals" box (kept per character; the adviser orders its advice by them) and a question box for questions of your own about the character's record. The last ten answers are kept.
- MelkTank: Monsters tab spell sets. The columns after S (WC FC Cp DC Cs NF) are now one of three sets, chosen with "Spell set" above the table: Void, Life, War (or Hidden). Life adds Bloodstone Bolt (BB), Drain Health / Stamina / Mana (DH DS DM), Martyr's Hecatomb / Tenacity / Blight (MH MT MB), Heart Rend / Harm Other (HR) and Curse of Raven Fury (RF); War adds Blast (Bl) and Wall (Wl) of the monster's element. What's ticked in a set you aren't looking at still counts. Life spells that cost you health, stamina or mana are only cast above a percent set on the Main tab, and a Drain goes first when the vital it fills is low.
- ACGodot: the log (acgodot-<account>.log) gets an '[fx]' line the first time each kind of effect is played on a creature, and says when no script was found so nothing is drawn. For tracking down effects that can't be seen (the Empyrean Handler's wind-up).
- ACGodot: every setting is kept per character (the options - video, sound, gameplay, name tags, chat windows and colours, camera, buff bar, XP tracker, keyboard - and where the windows and the plugins' windows are, and the high-resolution textures switch). A character's first run starts from the shared settings as they were. /saveui and /loadui carry all of them, the keyboard too, so a layout saved on one character sets another the same way; loading puts the video settings back at once, the rest show up the next time the game starts. (The layout that comes back by itself when the window changes shape still only moves windows and video.)
- ACGodot: emotes by name - /wave, /cheer, /laugh, /bow, /nod and the rest of Configure Keyboard's Emotes list, also written between stars (*wave*, which is still said as well). /emotes lists them. They went to the server as an unknown command before.
- ACGodot: /whereis <words in a name> says what the game knows of an item (where it is, its pictures, whether it counts as yours) - for items that don't show in the pack.
- ACGodot: the game's portal sounds play going into portal space and coming out of it.
- ACGodot (modern HUD): the Quests pop-up on the left has a KT's tab (the kill tasks) for everyone, and it remembers the tab you last used; Bounty and Augs there are for Infinite Leaftide only.
- ACGodot (modern HUD): on DreamWeave, Character Information lists that server's own augmentations - its experience and luminance ones with how far along each is, and its custom ones (vault entries, pick-up speed, spell duration) - read from /xpaugs, /lumaugs and /augs.
- MelkTank settings: every character now has its own settings file (Settings\<name>\MelkTank_Cfg_<server>-<name>.xml) instead of one shared file for all of them - so one client's hiccup can't reset another character's settings. The file is written whole, checked, then swapped in, with the last good copy kept beside it (.bak, and .big.bak before any save that changes more than 25 values at once). The old MelkTank_Settings.xml is only read now: a character is brought over from it the first time, and the new-server and /mtank copysettings features still take another server's entry from it and from the other character files.
- MelkTank settings safety: a load that can't read a character's file no longer carries on with the defaults and saves them over it - it restores from the .bak, then the newest Backup\ copy, then the old shared file, and tells you; if nothing works it says so and saves nothing. Every load, restore, bring-over and big change is written to MelkTank_SettingsLog_<server>-<name>.txt next to the settings (what changed, from what to what).
- MelkTank buffs and pets settings are per character too (MelkTank_BuffCfg_<server>-<name>.xml, MelkTank_PetCfg_<server>-<name>.xml next to the main settings file), written whole and checked with a .bak, restored from a copy if a load fails, logged in the same MelkTank_SettingsLog file.
- MelkTank new characters: a character with no settings file of its own (a new character, or a new server for one) now starts from a baseline - the old shared MelkTank_Settings.xml / MelkTank_Buffs.xml / MelkTank_Pets.xml hold just one entry, "NewCharacter" (Melka Summoner's, with the timing and navigation settings kept in; its monster list, weapons, items, pets, gems and other characters' names left out). It no longer copies the same name's settings from another server.
- Loot editor: a New profile button in the in-game editor ('New profile...' beside Save as...), the PC's Loot Editor ('New profile...') and the phone ('New', empty or a copy of the open profile). A new profile starts with no rules and is a plain .utl in the loot folder; a name that's taken is refused, nothing is overwritten.
- Adviser chat: an Adviser button on the left rail opens a chat panel beside the inventory (ACGodot's modern HUD) for talking to the local model - the same server as Session > Adviser. Three buttons at the top choose what goes along with the next question: Report (the History report), Item (the item selected in the game, with what it does and its numbers) and Gear (what the character is wearing). Only what is switched on is sent, and the buttons switch off again after sending. The answer is written in as it arrives; there is a Think-first tick, a New chat button, and the conversation is kept per character (MelkTank_Chat_*.txt).
- Phone: an Adviser page, one swipe left of the Inventory page - the same conversation as the Adviser panel in the game (MelkTank keeps it and asks the model on the PC). Report / Item / Gear buttons choose what goes with the next question; Item is the one last tapped on the Inventory page. The answer shows as it is written; New chat and Think first are there too. Remote 2.39.
- DreamWeave: Life as a damage type. Settings > Advanced > Server has a 'Life damage (DreamWeave)' tick (off by default). On: Life is in the Damage pickers of the monster rules, Items tab and pets, in loot profiles (Damage Type), the weapon compare (element, Life rend) and the item report text. A Life caster's '+5% vs. monsters' is read from its text when the server sends no number. The client's ID panel shows Life casters / weapons ("Life Spell Damage", "Life Melee Damage") always.
- MelkTank Looter: corpses and chests on another floor (more than 4 m above or below you - in range by the straight line, but the game can't get you to them) are left alone until you're on their floor, instead of trying to open them for about 10 s each. New 'Skip other floors (m)' next to the corpse range on Main and the Loot tab (0 = off, /mt set LootFloorGap).
- ACGodot: the selection card shows every spell on a monster, in a second and third row when there are more than four (it was cut at four) - the card grows to hold them.
- ACGodot: debuffs on your own mule and pets. Their appraisal is asked for every 3 s and the harmful spells it lists in effect show on the selection card and their name plate, with the time left worked out from when each was first seen. The client log gets a '[spells-on]' line each time the list changes (shows what the server really sends).
- MelkTank Support: new 'Buff player' section (Settings > Support). The "Other" version of your own buffs cast on another player, one spell at a time like the mule's: Life, Item, Attributes, Defenses, and trees for Weapon masteries, Magic, Combat, Crafting (tinkering, cooking, alchemy, fletching, salvaging) and Other skills (healing, lockpick, jumping, sprint, leadership, deception, fealty, attunements ...). 'Buff selected' casts the ticked ones on the player you have selected (ahead of everything but healing); 'Use selected player' picks the one player who's buffed automatically, between fights, again after the minutes set (who was buffed when is kept through restarts) - no fellowship buffing. /mt support lists what it found.
- MelkTank combat: 'Drains first' now also looks at the monster - no Drain Health / Stamina / Mana first-choice on one with 200 health or less (new box 'on monsters over ... hp' next to the percent, Main tab; 0 = always). Its health is its most (as told, else the species') at the share last seen; unknown most: the drain is tried. The drains still serve as plain damage when nothing else is ticked.
- MelkTank combat: new tick under 'drains first' - 'Resisted once: no more drains for recovery on it' (on by default). A monster that resisted a drain cast for recovery isn't drained for recovery again; the next ticked life spell goes at it. The drains still serve as plain damage.
- Your own corpses on the HUD's Corpses tab: when you die the place is remembered (kept in the character's settings) and listed at the top of the tab - even far off or not loaded - as "Corpse of <you>" with how long ago and how far, until it's looted, 2 hours old, or removed. Right click it (or double-click) for directions: the map opens on it and marks it, the arrow points at it and chat says how far and which way (a dungeon opens that dungeon's map). Each row has a Remove button. Right clicking your own corpse when it's about gives the same directions.
- MelkTank pets: 'Pet leveling: attack it too after [3] min' (Settings > Pet Options). For leveling the pet on high-level monsters with the rows only debuffing them: a monster fought that long (from your first debuff - the Tracking tab's time) and still alive is attacked as well - the row's A counts as ticked - so it dies and the next one comes. Per monster; off by default. 'PETKILL' line in the debug log.
- MelkTank combat: A (and S) now fall back to Bloodstone Bolt (the life school's bolt) when there's no war / void spell you can cast for the monster's element - a life caster's A attacks with it, and so does 'Pet leveling: attack it too after'. Nothing changes where a war / void spell is found.
- Directions to your own corpse (right-click it, or the tracking list) now open MelksQB's travel popup - the route there with its Auto travel button - instead of the map arrow; a dungeon corpse by its room (new /ga cell command).
- DreamWeave summoner casters (Summoner Baton / Sceptre): the item panel shows a 'Summoner Focus' box with the % above and 'Summons Dmg' under it, as the Life wand's; the loot editor has a 'Summons Damage' field (Weapon group, DreamWeave only) that reads the % from the item's text.
- DreamWeave Classes page: the class tabs go by points spent, most first (General last); arrows at the top right inside each tab move it one place, and 'Auto' goes back to the points order. The order is kept per character.
- Modern HUD selection box: a monster or player shows the weapons in their hands as small pictures at the bottom right (left click chooses the weapon, right click looks it over without choosing it); a weapon in someone's hands shows who holds it (left click chooses them, right click looks them over). The pictures are larger, show the item's hover info (a weapon) or who and how far (a holder), and the box grows to fit them. The box isn't rebuilt while the mouse is over one of them, so its hover box stays.
- Adviser window: coordinates in its answers are links (click opens the travel window / arrow, right click copies), `code` and code blocks copy when clicked, and each answer has a Copy button - the text can't be selected there.
- Your own corpses are kept until you loot them or remove them by hand (no 2-hour limit; up to 30), and each lists what you lost on it - what you carried just before dying and don't now - in chat after a death and in the Corpses tab's tooltip. A spot you stand next to with no corpse there is marked as maybe rotted away.
- Pets window: a TS button by each combat pet's Sum (not the mule) sends /telesummon to bring the pet next to you.
- Debug log: TIER lines say what the server answered about the tier after each portal (for working out a wrong tier).
- DreamWeave Market tab: a price is coloured by what you have in the bank (from the last /bank): green - you can pay it, yellow - it would leave you under 1,000,000 pyreals, red - you can't (hover for the numbers). The listing's facts and appraisal lines are in three even columns with gold labels and bright white values; item names are cyan.
- Healing options: Emergency heal. Already in magic mode and health under the % set (default 40), it sends Stamina to Health Self of the level set (default 3; one you don't know: the nearest known) over and over, ahead of any healing kit and ignoring the wait after the last cast and any misses, until health is back over the %. Combat, buffing and looting wait while it does. Off by default; /mt set EmergencyHeal on.
- Emergency heal: 'Revitalize after' - the highest Revitalize Self you know is cast right after each Stamina to Health lands (heal first, then revit, then the heal again).
- Your corpse: dying with 'You have retained all your items. You do not need to recover your corpse!' no longer puts a corpse on the Corpses tab (nothing to go back for).
- Examine panel: DreamWeave's fragments (Raw Fragment) - the long description's 'Dungeon: Any Level: 185 Loot Tier: 7 Modifiers: none Pressed: ... Experience: ... Luminance: ... Entries: 3 of 3 Unpressed' are rows on the item card now, with the text around them kept underneath.
- Organize: the debug log's 'ORG  <item> to <pack>' lines say which rule moved it ([rule 11: ...]), for finding out why something went where it did.
- DreamWeave > Threads (new tab, between Mule and Market): makes a Thread Gem for you at the Drift Network fountain - pick the Raw Fragment's level, up to nine components (scarab, herb, powder, potion, talisman, four tapers) from what the Reagent-Steward sells, and a Lure; Build buys each from its vendor (fragment: Fragment-Clerk, components: Reagent-Steward, lure: Lure-Steward), loads them onto the fragment, and presses it at the Fragment Press. Options: talk to the Survey-Archivist first, take an imprint (buys a Fragment Mold) before pressing, or load the blank fragment from a mold in your pack. It checks the bank first (Trade Notes are 250,000 pyreals each; Promissory Notes their own line) and stops with a message at the first thing that goes wrong. Every pressing is kept (components, lure, the modifiers the gem carries) and the tab shows what each component has given so far.
- Threads tab: a pressing keeps the fragment's level and the gem's (a scarab can move it), and the tab counts the level change with each component.
- Threads tab: the scarab's effect on the gem's level (Iron keeps it, Copper -5, Lead -10, Silver +5) is known and shown - 'Gem level: 175' before you press. More can be added in MelkTank_ThreadFacts.txt (Lead Scarab=gem level -10, a line each).
- Options > Debug: 'Raw data for players', 'Raw data for NPCs' and 'Raw data for monsters in the ID panel' - every property the server told, under their panel (like the one that already shows it for items).
- Threads tab: a scarab is only credited with the gem's level; the modifiers are credited to the other components (each is one modifier).
- Support (helping fellows): the Infuse spells' seventh level - Gift of Essence (mana), Vigor (stamina) - were not counted as Infuse at all (filed under another family name); they are now, and 'Also give mine when theirs can't fill it, or I don't know it' (on by default) casts them when the Heal / Revitalize / Mana Boost spell you have can't fill what they're missing, or you don't know it, while your own is over the floor.
- Examine panel: an augmentation gem shows its Augmentation Cost, with commas (2,000,000,000).
- Loot rules: the multiplier fields - Attack Bonus, Melee / Missile / Magic Defense Bonus, Elemental Damage vs Monsters, Summons Damage, Damage Bonus and Damage Modifier - take a percent too: 'at least 10' is the same as 1.10 (a number of 3 or more is read as a percent; 1.10 still works).
- Items tab: more than one compare weapon per group - one for each element (damage type). A looted wand, melee weapon or bow is compared (the 'vs' line, and the Damage vs Equipped rules) with the ticked one of its group that has its element, and only with the top ticked one of the group when none has. A Life wand and a Summon baton, or two elements on ILT, are each compared with their own kind. The compare weapons are looked at once every couple of seconds (and when a tick changes), not for each item.
- Death message: 'You've lost your ...' fills in what was lost on the Corpses tab exactly, and 'Your corpse is located at (43.4N, 85.4W)' sets the corpse's exact spot.
- ACGodot's window title now says the server: "ACGodot - <character> @ <server>".
- Give window: a Take tab - assign a key and a chest, a number of keys (0 = all), and it uses the key, opens the chest, loots it with your loot profiles, closes it once nothing is left to take, and starts over.
- Loot chat lines (Looted:, ItemInfo:, a chest's items): the rule name and the item's name are coloured like the rule in the hover text - green keep, purple sell, orange salvage, cyan the rest, grey none.
- The selected-item card: a stack of yours gets a slider (how many) and a Split button between Examine and Use.
- Item panel: magic items show "Arcane Lore to activate" (the item's ItemDifficulty) in Requires under the wield lines, green or red against your current Arcane Lore.
- Item panel: ACE and DreamWeave item sets show as a set ("Adept's Set: 2 of 5 worn / Now / Next / Full set") from the game's set table and the pieces you wear, as Infinite Leaftide's own set text reads. Its custom bonuses stay as the server writes them.
- Thread gems tab: each pressing now keeps the full effect lines with their numbers, and a Strengths section shows what each modifier came out at (average, range) for each taper and talisman combination - so a taper alone can be compared with the same taper plus a talisman.
- Items that carry a spell or mana show a blue outline on their icon; ones with neither keep the plain outline. The outline is four pixels thick, a deep blue.
- Thread gems tab: what the game says each component does when it's loaded ("The fragment takes the Powdered Bloodstone. It may add Green Jade Affinity.") is kept (MelkTank_ThreadRoles.txt) and shown with each pick.
- Cloak proc line on the item card (type 1 casts its spell on strike, type 2 is the 200 damage reduction); the armor panel shows, in brackets beside the armor level, what it is without the item's own spells - on worn armor whose spells are working only.
- The Requires section also lists the second skill a magic item asks for to be activated (Missile Defense and the like), coloured by your current level.
- Spell Options: a 'Self buffs: the highest level you know if its chance is over 40%' option. Buffs cast on yourself use the highest known level above 40% chance instead of the chance set for everything else (heals, combat, buffs on others and items keep it). With it on, the school list adds a 'self buffs:' line where the level differs.
- Items - Organize: 'Stop organizing for [30] seconds when I move something' - a checkbox and a seconds box. After you move something in your packs or split a stack by hand, the organizer and the auto-stacker leave the packs alone for that long (it was a fixed 3 minutes).
- DreamWeave > Tinkering tab (after Threads), from the wiki's Custom Crafting pages: pick what you want done (armor with or without ratings, weapon/caster/shield mods, Prismatic Drift Stone, Life Rending, jewelry aspects, Brewer's Cauldron, Serpentine, requirement fixes, Weaver's Loom, Hammers and the Salvage Roller) and get a recommended path; each step says whether you carry the Hammer/bag/gem and, if not, where to get it. Also: salvage table with what you carry, Hammer bags-per-skill with your own skills, the Marketplace stations with NPCs and costs, auras, aspects and commands, and buttons for the wiki pages and the Salvage Simulator.
- MelkTank: a weapon on the weapon list that isn't in your inventory is now said once in chat ('another weapon is used instead') instead of being skipped quietly.
- Looting: 'Loot spell scrolls I don't know' has an 'Only one of each' box (on): a scroll of a spell you don't know is left when you already carry a scroll of it, or picked one up in the last two minutes - no stack of duplicates.
- Settings > Healing: 'Top off health / stamina / mana to [slider] %' - keeps a vital up between its 'below' line and the top-off line. A dropdown under each picks how: Drain (default - a Drain Health / Stamina / Mana Other at the monster in front of you, whatever its DH / DS / DM box says; not one under 25% health, past 9.5 m or that resisted a drain), a spell, or a kit / potion. All off by default, so nothing changes for anyone who doesn't tick them.
- Spell Options: 'Level 1 drain' beside the other level 1 boxes - Drain Health / Stamina / Mana Other at level 1 (the fast cast) instead of 8, for the Monsters tab's drains and for top-off by drain.
- DreamWeave monster database: the server admin's VTank pack merged in - the real damage-type order for 359 DreamWeave monsters (75 existing entries updated, 284 added with their species and health). Only this server's file; what you learned from real appraisals (species, health) is kept.
- Modern HUD: the Info button (off the item bar's bottom left) is a plain backpack outline, and its whole box goes yellow, then red (from twice your limit), as your burden goes over 100% of what you can carry. Under 100% it looks as before.
- Modern HUD: the 'ON YOU' chips and Spells > Active show Vitae with what it costs you - 'Vitae 3%'.
- MelkTank vendoring: 'Never sell rare, attuned, retained, tinkered or imbued items' (Items > Vendor, on by default). They stay in your packs even when a Sell rule matches, and chat says what was kept back. What's about to be sold is identified first; anything that can't be is kept back too.

**Fixed**
- Monster weaknesses: the built-in table had Slash, Pierce and Bludgeon mixed up (skeletons were down as weakest to Pierce; it's Bludgeon). Your vtank_gameinfo.txt is put right by itself; lines you changed are kept. Your own Monster DB entries were never affected.
- Routes: backing up and coming again counted as stuck after 5 seconds however well it was going.
- Logging in: the request is sent again until the server answers. One lost packet left the client on 'Connecting' for good.
- Casting: only a cast's own 'done' frees the next cast. A healing kit or anything else used while casting let the next one go too soon ('You're too busy!').
- The client waits 60 seconds of silence before giving a connection up, as long as the server does (it was 30).
- At login the server is told you've arrived once the world round you is built, as after a portal.
- Loot All: a thing the server was too busy to give is asked for again instead of being left behind.
- Some trees, rocks and bushes leaned the wrong way.
- Going through a portal: the server is told you've arrived once the place is built on your side (8 seconds at most), not the moment you're put there - so monsters aren't at you while the screen is still the tunnel. Nothing about your movement is sent until then.
- Other players: one first seen coming out of a portal disappeared the next time they changed what they wore. Messages about how a player used to be (from before they logged in again, or an older place) are let go by, and someone teleported is put there instead of sliding across.
- Salvage: a bag's workmanship was read as the total of everything in it, not the average - so the 'best' bag wasn't always picked.
- The mule spinning on the spot - after it lines up a shot, and for 3 s after every summon or portal: a turn the server mentioned was carried on with nobody to stop it. A mule's (and any pet's) heading is now only the server's, and for anyone else a turn ends as soon as the server's heading stops changing (or after 3 s).
- Gear mana top-up: a second mana stone went on right after the first when one item still read short (Doublet at 80%) - the stone had already said 'Your items are fully charged'. The items the stone names (all of them once it says fully charged) are now taken as full till their mana reading changes.
- Buffing the mule was much slower than buffing yourself: it waited a full second after each spell landed, and 1.5 s before asking again. It now goes the moment a spell lands and asks again every 0.3 s until the incantation is heard - the self buffs' timers (with 'Don't ask for a cast again while it's going' on, the Buff cast asked again after setting).
- Hunting an area with a landblock under Getting there: a circle or outline that spills over that landblock's edge no longer sends you off on the trip back to it. Inside the area (or up to 150 m past a circle's edge) the hunt just walks back in itself; the trip (auto travel, recall, portal) only starts from further away.
- Hunting an area: a spot or outline 400 m away said 'is 398 m away - not here, waiting' and never went (the limit was max(300 m, your Nav 'don't run further than' - 200 m here)). The hunt now runs back to its area from up to 1500 m (or your Nav limit if it's bigger) by itself; further than that it still waits (you're somewhere else).
- Rebuff with /rebuff (10,000+ QB): the spell gems on your Buffs tab weren't used - only the by-hand rebuff did that. Rebuff now, the timed full rebuff and a /rebuff you type now use every ticked gem as soon as the server says 'You feel a surge of ultimate blessings flow through you and all your gear!' (or 30 s after /rebuff if that line never comes). The new-armor rebuff doesn't.
- A build swap (hot reload) during a hunt 'round where Nav was turned on' made the new build take wherever you stood as the new centre. After a portal that is the town network: it roamed 80 m, walked into the 'Portal to Zaikhal' and ended up there. The hunt's centre now goes across the swap with it, so a hunt that was waiting ('too far from the area') keeps waiting.
- Item panels: 'Requires Base <skill> to wield' now counts your enlightenments (each adds one to every base skill). A base skill showing 611 with 205 enlightenments is 816, so an item wanting 725 shows as met instead of red. The skill tooltip lists the enlightenment line and the Base skill is the sum. (Base amounts the server told earlier are kept as they were, and learnt afresh the next time it says one.)
- No mana stone (or nothing needed mana): the mana top-up held the whole engine - fighting, vulns, heals paused, 'Mana - no mana stone' - for about 22 of every 30 seconds (and 52 s after 'nothing needed mana'), interrupting the vuln casts. It now holds for only the 2 seconds after a stone is actually used; with no stone it just checks again every 30 s without stopping anything.
- MelkTank / MelksQB auto travel on DreamWeave: the /tn (and /dn) recall takes 15 s to go off, but the step waited 10 s and then moved on - walking away from it. A recall command step now waits at least 22 s, and carries on as soon as you've come out of the portal (1.5 s after), whatever the step was set to; the trip's own recall and auto travel's /tn and /dn steps are set to 22 s, and the planner counts /tn and /dn as 17 s.
- ACGodot: a creature the server describes as one that can't be fought (a yellow NPC - a guard, a fountain, or a monster described again after it died) now has a line in the client log ('[kind] name guid is an NPC: what ... useable ...'), to find out what the yellow, standing, 'dead' monsters are being sent as.
- MelkTank: a priority heal now interrupts buffing of anyone. The buffer (your own buffs, the fellowship's) kept casting its list over the heals for the player you follow, the fellowship and the mule (only your own healing and Vitals held it); it now waits while one of those is due or on its way, and carries on after. (The mule's own buff round already gave way to its heal.)
- MelkTank DreamWeave: the incantation check added to the mule heals and buffs never saw 'You say' lines (DwInfo's chat reading doesn't get them), so every heal was 'dropped' and cast again, and every buff was sent twice. It's read from the fight's own chat reading now.
- MelkTank DreamWeave mule buffs: every other spell of a round was lost (28 sent, 14 landed - Web of Defense, Executor's Boon, Ogfoot, Temeritous Touch, Bolstered Will, Heavy Weapon Mastery, the protections, Blood Drinker, Swift Killer...). The next was sent 2.3 s after the last, while the game was still recovering from it, and dropped. Each now goes out once the last has landed and had its second of recovery, and one the game never started (no incantation within 1.5 s) is sent again.
- MelkTank / MelksQB windows (the tools windows) are now on top of everything: plugin windows (the Mule panel, Control, Tracking...) under one are no longer drawn over it, and a click on the window is the window's - it no longer goes to a plugin window behind it, or to what it covered. Its page is brought to the front when it opens.
- MelkTank monster list: the 'level' rules (level > 40 && level <= 79 ...) read the game's stock level for the kind when a monster hadn't been looked at (a level-80 Tumerok Major counted as a 70, so it got the 40-79 row's spells instead of DEFAULT's Gravity Well). The level is now the server's word for that one, else this server's monster list, and only then the stock level. The monster list also no longer learns the stock level as if it were real.
- Mules, pets, monsters and other players no longer run on the spot (with the sound of running) when the server has stopped moving them - held up, or a pet that has stopped following. With no new place from the server for a moment (a little longer for a slow-updating one) they stand, and take up their run again when places come again.
- MelkTank DreamWeave mule: when its buffs were last cast is now kept in the character's settings, so a plugin hot swap or a restart no longer forgets it and casts them all again - the mule still has them.
- Name tags and the selection show a monster's level as this server's own monster database has it (learnt each time one is looked at: Tumerok Priest 60, Gladiator 80) instead of the game's stock data (70, 74) - the server's own word for that very one still comes first.
- MelkTank DreamWeave mule heal (Priority), still slow: a heal sent the moment a debuff cast landed was dropped by the game (it needs the second of recovery), and the next try came 3.5 s later; and a cast that never started was waited for 4 s. The heal now waits out the recovery after a landed cast (and no longer than 3 s for one that never lands), and if the game shows no incantation within 1.5 s of the heal it's counted as dropped and cast again at once.
- MelkTank DreamWeave mule heal (Priority): the heal was sent while the fight's own cast was still on its way, so the game dropped it, and in the gaps the fight cast debuffs with the mule under the threshold. The heal now waits (4 s at most) for that cast to land before it's sent, and once cast the fight holds until it's seen to land (3.5 s at most).
- MelkTank DreamWeave: vulns and DoTs you cast by hand with DreamWeave's own spell names (Gravity Well, Gossamer Flesh...) weren't counted on the monster - the name wasn't in the table. They are now, so they show on the monster and aren't cast again until they run out.
- MelkTank DreamWeave mule: the buffs are no longer cast again when the mule comes back (sent away, called again, or dead) - it keeps them for their whole length. They're cast again only when the time is up (Mule tab > Buff the mule > min later, or the shortest spell's time), whether the mule was out or not.
- Camera: indoors, if the room's collision couldn't be asked for the camera's spot, the overhead view could put it right up through the roof; it's now held to the usual 25 m there. (Normally it stops at the roof as always.)
- Camera: high up (the overhead view) the land was all haze - the distance haze was counted from the camera. It's now counted from where you stand, so the land stays clear however high the camera is.
- ACGodot: the client froze (frames of 4-8 seconds) with the Fellowship window open in a big fellowship (about 70 people). Every fellow's health, stamina or mana change rebuilt the whole list, 35 ms each; past 30 a second it never caught up. The Social window is now made again at most twice a second (every 5 s while it's shut), and the modern HUD's Fellow page at most twice a second too. A fellow whose health, stamina or mana moved now has just their bars changed in the list (0.17 ms instead of 35 ms); the list is made again only for a new name, level, join or leave.
- MelkTank restock trips: a meta that keeps you in one place ("not in Iron Sill: go back") took the route from under the trip the moment the marketplace gem landed, so she recalled, was sent straight back to the dungeon, and nothing was restocked. A running meta now waits while a restock trip is going (its log says 'waiting - restock trip'). And a restock whose gem never worked (used while busy looting) no longer waits out 25 minutes: after 40 s far from the next step it counts as the item not working, and the restock is tried again in five minutes.
- ACGodot: the client now tells the server it has arrived after every teleport the server makes, even one right after another (it used to skip the second within 2 seconds). Aimed at the Gauntlet lobby where the server ignored every portal use until a restart (Godzuki, 23 Dec).
- Auto travel to a dungeon could route through the dungeon in the landblock next door (to The Iron Sill by way of Colier Mine), then try the same dead end every ten minutes all night. A dungeon asked for by its landblock now has to be reached in that landblock.
- MelkTank trips: when auto travel starts and then fails, the trip now does your own recall (a spell or a command such as /dn) instead of giving up; a trip that fails the same way three times running waits 30 minutes between tries, not 10, and says so once.
- '/ga landblock XXXX vN' looked for a way in using the previous trip's dungeon version.
- A kill task handed in could read as done again for a few seconds at every quest-list read, and after a plugin reload.
- MelkTank: a weapon left on your corpse was still counted as carried, so it was wielded over and over and nothing was attacked.
- MelkTank: a plugin update arriving in the middle of a restock trip no longer leaves the patrol stopped at the end of it.
- MelkTank pets: with no Encapsulated Spirit, the 'recharging when clear' line is said once, not every minute.
- MelkTank Pets pop-up (DreamWeave): a second pet line only shows when two pets are out; otherwise it is one pet and the mule.
- MelkTank: a restock trip whose first item (the marketplace gem) wouldn't work mid-fight no longer waits out the trip's 25 minutes far from the next step, over and over - it goes back to the fight and tries again in five minutes.
- ACGodot: shut doors stop you again. Since the 21 Dec build the client let you run through every ordinary shut door; a server that checks where you are put you back (DreamWeave's "Blink detected, relocating to last known valid position"). The Colosseum's arena doors are still walked up to.
- ACGodot: IMPORTANT - a chat line of 256 characters or more (a pasted ItemInfo line) was sent whole. The server passes such a message on with the wrong length, so everyone on the channel got a mangled message (and clients were knocked out). The client now never sends more than 250 characters in one message: a longer line goes as several messages. Update before chatting with long lines.
- MelkTank: a corpse that holds a rare is looted. The server adds "This corpse generated a rare item!" after the killer's name, and that was read as part of the name - so the corpse was nobody's and was never opened.
- MelkTank: /rebuff on Infinite Leaftide (10,000+ QB). A rebuff started within the server's minute of the last /rebuff - or of one you typed yourself - used to cast every buff by hand, one by one, while the first was still landing. It now waits out the minute (a rebuff you asked for is sent when it's allowed; a triggered one looks again afterwards), and the watched buff isn't looked at for 75 s after a /rebuff instead of 15.
- ACGodot: freezes of several seconds on Marae Lassel (DreamWeave). The "Sky Rift" there is an effect scaled 10,000 times; the client filed it into the collision of hundreds of thousands of ground cells every time the server sent it, 0.3-0.6 s each. Objects scaled over 100 are no longer put in the collision.
- MelkTank: on servers where every spell level can be cast (DreamWeave), Bloodstone Bolt, Martyr's Hecatomb / Tenacity / Blight, Harm Other and Curse of Raven Fury were all picked as "the strongest" of the one family the game files them under - ticking BB cast Heart Rend. Each now uses only its own levels.
- Hotkeys (MelkTank Settings > Commands): only a handful of keys reached plugins, so a hotkey on F1, F4 or most letters never fired. Every letter, digit, F1-F12, punctuation and keypad key does now (ACGodot b867).
- Launcher: stopped looking for game processes and asking each game over HTTP on the window's own thread (Launch, Stop, Kill and Settings > Services) - that made the window go 'Not responding' on Windows. It also writes a line to the launcher log, with where it was stuck, whenever the window stops answering for 3 seconds.
- The warning swirl some monsters play before a big spell (the Empyrean Handler on Infinite Leaftide: 'AetheriaLevelUp') was replaced by AC2's version, a few tiny sparkles nobody could see. It's AC1's own now - big blue, orange and purple clouds (ACGodot b874).
- MelkTank restock trips: only peace mode is needed before the marketplace recall - monsters attacking no longer hold the trip up (it waited up to a minute for the fight to end) or make it give up when the gem doesn't work out of peace mode.
- Portal space (on login and after a recall or portal) lasted a fixed time or only till the client had built the area, so you could come out while the server still had you in its bubble: monsters standing still, and you unable to move. It now stays up until the client has finished loading and the server has let you out of the bubble (at most 30 s).
- Login portal space now also waits for the plugins to have started (their first frames take seconds): you no longer stand in the world for 5 seconds before MelkTank, MelksQB and the rest all print at once.
- A thing of the creature kind that sits in a pack or a hand is an item, not a creature (a server's own items can be made of one): it was dropped as a creature and never reached the pack. (Aimed at ILT's Oak Target Drudge kit bought from Wicked Wares, which didn't show in the bags.)
- ILT's Target Drudge kit: once set down it is a creature - Use on it no longer walks up and tries to pick it up (the server refused, and the client then took the dummy off the world as 'not there any more').
- Radar and minimap in dungeons and caves: creatures more than about 4 m above or below you (the floor above or below) are no longer shown; the limit was 7 m in dungeons and none in caves.
- MelkTank: a monster was marked [BLOCKED] ('two attack spells never reached it') while standing a metre away and being hit. A heal, restore or buff cast right after an attack bolt cancels the bolt - no hit line comes - and that was blamed on the monster (a life mage's bolts cost stamina, so restores came all the time). An attack cut by another cast no longer counts as a miss; real misses are still caught.
- MelkTank Buffs: 'Wait for monsters to clear' now covers every automatic rebuff, not only replacing dispelled buffs. With it off, the timed full rebuff (and the new-armor rebuff) starts when the buff time runs low even with monsters on you, instead of waiting - and 'Pause buffing to fight monsters' no longer pauses either. Rebuff now never waited.
- MelkTank combat: monsters marked [BLOCKED] while they were being hit (Gilded Husks, Shades). The wait for a bolt's hit started when the bolt was asked for, but the real cast only starts once the last one has finished, about a second later - the wait ran out before the hit could arrive, twice in a row. The wait now starts when the cast really begins ('You say ...'), and a cast that never began isn't held against the monster.
- MelksQB reads a character's portal gems from the character's own MelkTank settings file (old shared one as the fallback); the phone's loot-profile folder lookup looks in the character files first.
- MelkTank: Belly of Lead, Ataxia and other lasting debuffs you cast by hand that have no slot of their own (Slowness, Clumsiness ...) now show on the monster - in the Tracking tab's debuff column (initials and time left, hover for the name) and as icons on the monster's name plate. Looked up in the game's spell table by name; they're only shown, the fight never casts or refreshes them.
- MelkTank: a vuln or debuff you cast by hand wasn't counted on the monster when the game's line ended "..., refreshing X" or "..., surpassing X" (the cast-line check took that as part of the monster's name) - Archer's Gift recast on a target that already had it never showed. Fixed.
- ACGodot: the selection card of a mule (a player-shaped thing named '... Mule') no longer shows the Trade and Tell buttons - Examine and Run to stay.
- ACGodot: the mule's Trade/Tell buttons are also left off when its appraisal description ("Your account mule, standing with you in the field.") says it's a mule, not only by its name.
- ACGodot: a mule is no longer told by its name (players can call a character Mule) - by its appraisal description ("... account mule ..."), or by being named for you ("<you>'s ... Mule"). Used for the Trade/Tell buttons and the mule's turning.
- MelkTank buffing: no more full rebuff at every login - right after login the game hasn't told your spells yet, so nothing looked up and the rebuff started a second in (every spell 'refreshing'). Nothing about buffs is judged (rebuff, gem recast, replacing 'dispelled' ones) for the first 20 s after login (a fixed wait now - the first try, waiting for the spell list, didn't stop it). And a death without the Enduring Enchantment augmentation now starts a full rebuff 10 s later (once buffing is on - the 'turn off buffing when you die' tick holds it until you turn it back on), not only the gem recast. Tuning > Buffing: 'Wait after login before judging buffs', 'Rebuff after a death, after'. What the buffer says in chat (why a rebuff started) is also written to the debug log as 'BUFFS ...'.
- MelkTank Support: heals and buffs on other players, fellows and the mule reached only 20-22 m, though the game's range for Heal Other is far more (a Heal IV went 70 yards). The reach is now 60 m (Tuning > Casting: 'Heal / buff reach'), used for the fellowship / followed player heals, the mule's heal and buffs, and Buff player.
- MelkTank combat: a spell of a school that's untrained is never picked or cast - the attack, debuff, buff and life spell lookups skip it (a known spell of an untrained school can't be cast: it was tried). With war / void trained and known, A still uses those; Bloodstone Bolt only stands in when none can be cast.
- Your own corpse just across a landblock edge was listed as 'elsewhere' / 'not in the area you're in': outdoors it's now measured across landblocks.
- Tracking > Corpses: your own corpse showed twice once you got near (the kept spot and the real corpse); the kept spot is now left out whenever the real corpse is in sight.
- Rebuff right after a login: a Creature Mastery reading below zero in the first two minutes is taken as 'not known yet'; when the rebuff does trigger, the debug log says what was read (BUFFS lines).
- DreamWeave: Life is now offered as a damage type in the monster, weapon and pet pickers and in loot rules without ticking 'Life damage' in Settings (the tick is gone).
- Items > mana looting: an item holding mana is only picked up when there are more stones with room than items already waiting to be drained, and a stone just used counts as full until it is looked at again.
- Modern HUD: the inventory (and other right-hand) drawer no longer grows taller over the item bar when it's closed and opened again; the old page is taken out at once when the page is rebuilt, and a grown drawer goes back to its kept size.
- Rebuff right after a login with a worn thing that casts Creature Mastery (never runs out): the list of spells on you now includes the ones a stronger spell covers, each with its own time, so the cast one's time is read and no rebuff starts with time left.
- Rebuff trigger: watches the creature or life spell you cast on yourself with the least time left (the first cast), not a fixed Creature Mastery; a spell a worn thing holds with no end is left out; the log notes what the server sends for each spell at login ([ench-read]).
- A monster the server describes again as something that can't be attacked (what's left of it after it dies) is taken off the screen, instead of standing there as a yellow NPC that plugins keep listing.
- Buffs tab showed everything "not active" (and kept rebuffing) on a character whose game window was started before the last update: the spell list now falls back to the older client's list when it can't give every spell.
- Hunt: the trip back to a tier 11+ area (auto travel) now asks for that tier's copy (v13 ...) - it used to take whichever portal gem was quickest, once the tier 11 one, leaving the hunt waiting in the wrong tier.
- Hunt with "go outside the area for an alert": after alerts take it up to 1000 m out (was 300 m) it runs back instead of starting an auto-travel trip.
- Routes: the 'Mob Pack' presets (Player skip: another player within N m skips the combat steps) counted your own mule as another player, so with the mule beside you the combat on / wait / combat off never ran. Your own mule is left out now - for the Player skip, and for the hunt / patrol keeping away from players.
- Combat: a monster behind a wall or something in the way (or one the server said 'no line of sight' to) is still debuffed and drained now. Only the projectiles need a clear line - the bolts (Bloodstone Bolt too), arcs, streaks, rings, Martyr's, Raven Fury, Nether Fracture. Vulnerabilities, creature debuffs, the curses, Drain and Heart Rend don't, and Destructive Curse needs one on Infinite Leaftide only (a bolt there). When every monster in range is out of sight, Drain / Heart Rend (when ticked) are cast at them too.
- DreamWeave Market tab: a listing's description with a % in it (Cloak Weave Amplifier, Rear Guard Mantle: '100% to 200%') showed as rows of ????? - it was drawn as a format string. Drawn as plain text now (the Adviser's and History's grey notes too).
- DreamWeave Market tab: the icons that were missing (items with a palette colour, and the plate / underlay / overlay layers the site stacks - drawn as the site does now), cantrips missing from a listing's spells, spells cut off at the column's edge. The listing's layout: facts on the left, description (gold) and the appraisal's lines in two columns well over to the right with bright white values, and the Rating / Set / Spells under both in coloured boxes like the website's (green for cantrips).
- Banes, Impenetrability, Lures and Brogard's cast by a plugin 'on yourself' (the main banes) went onto whatever weapon or armor you had selected; they now go on you (what the game does with them) whatever is selected. Casting them yourself on a selected piece of gear is unchanged.
- An item the server won't identify the first time (another player's weapon: its identify check failed) is asked again up to four more times, a second apart; the panel keeps the first answer and shows the full one when a try passes.
- ID panel: another player's weapon (or any item the server deleted and made again) could not be identified - the panel shut the moment it opened, because the item stayed marked as deleted for as long as the client ran (a restart cleared it). It's unmarked when the server makes it again now.
- Threads tab: the Potion slot had nothing to pick - the potions are the alchemical components (Brimstone, Cadmia, Cinnabar, Cobalt, Colcothar, Gypsum, Quicksilver, Realgar, Stibnite, Turpeth, Verdigris, Vitriol), and the Herb slot no longer lists them.
- Selection box: a creature's or player's shield now shows with their weapons (the little pictures at the bottom right: click one to choose it, right click to look it over). Only the weapons were listed.
- A player the server hid (coming through a portal) and then described again as visible could stay unseen - shown again now; the client log says '[players] <name> shown / hidden by the server' for each change.
- Fellowship panel: a fellowship with no name (the server's 'You have joined the fellowship ""') showed 'You do not belong to a fellowship' and the Create box on the Social page. Being in one is told by having fellows, not by the name now.
- ID panel raw data: it was added again under the panel every time the health bar refreshed (the same monsters' data piling up); it's one dump now, in place. A monster or NPC the server won't identify still shows what's known of it (where it is, its state) when the raw data option is on.
- Loot: 'Damage vs Equipped %' (and the 'vs' score on an ID) now counts a weapon's Resistance Cleaving - a vulnerability of 1 + its amount for the element it names, the larger of that and its rending (the game's own rule: they don't add). A Life wand with cleaving was scored on its +% vs monsters alone. (DreamWeave gives the amount but says the element only in the item's text - read from there.)
- Looting: your own corpse, opened by hand, now has everything taken off it - no loot profile needed and none of its rules asked (it was only taking what a rule wanted, like any other corpse).
- Buffs: after a death the rebuff is no longer run a second time when a full cycle had already started since the death.
- Picking up: something off the ground or out of a corpse/chest for a full pack now goes straight into a pack with room, and if the server turns a pick-up down it's tried once in another pack - not asked for the full one again and again.
- The same character name on two servers (both logged in at once) no longer shares files: the live settings, meta variables, pack settings, pack log, gear, base stats, corpses, salvage, bounty ledger, window positions (MelkTank's and MelksQB's) and the debug/perf/memory logs now carry the server in their name, like the main settings do. A character's existing file is copied to the new name once, the first time it logs into a server. The phone reads the new name too.
- DreamWeave's marketplace: bridges, planks, stairs and ledges built from server things marked 'ignore collisions' were walked through, so the junction rooms were pits and the doorways into them stopped you. Only doors (and the Colosseum's arena doors) are walked through now.
- Quest list timers: a /myquests flag that can only be solved once (an "access" flag) no longer counts as the quest's cooldown, so Aug Gem: Sir Bellas shows its 20 h pick-up timer, not the 6-day access one.
- Compare: a DreamWeave summoner baton is compared by its Summoner Focus (+13% vs +15% summons damage), which also counts in the damage estimate; the meaningless "Monsters -100% vs ?" line is gone for batons.
- DreamWeave's Legendary Armor / Magic / Weapon chests now show your Durable Legendary Key on the selection popup (a Key button), by the chest's name - the key table is made from another server's database.
- DreamWeave class skills: a class Training (Archmage Training: +10 Mana Conversion, Arcane Lore, Magic Item Tinkering at rank 1) now counts in those skills' base like the Enhanced skills do; and after a reset the old remembered '+10' (Life Magic) no longer lingers - MelkTank's newer read of your abilities wins.
- Skills panel: what DreamWeave's class skills add to a skill (Archmage Training's +10 Arcane Lore, Enhanced skills) is in the number shown and used for wield requirements, as the server counts it - it only showed in the tooltip's base figure before.
- "The X is locked." in chat now only shows for a chest or door you tried yourself (the sound goes to everyone nearby, so a portal bot standing by the Legendary Chests got the line whenever anyone else tried one). Thanks vain.
- Nav, 'Back up and try again' on the way back of a there-and-back route now backs up toward the point it just came from, not to the lower-numbered steps (which are ahead on the way back). Thanks vain.
- Vitae now lowers the skill numbers (1% per point of vitae, off the skill with its spells on - what wield requirements are held to), shown in red in the skills list with a Vitae line in the tooltip; they rise again as the vitae clears.
- Vitae also lowers the primary attributes shown and the stamina and mana maximums (1% per point), with a Vitae line in their tooltips. Health's maximum is the server's own number, as before.
- Moving something in your packs, or splitting a stack, by hand now pauses the organizer and the auto-stacker for 3 minutes (they put a split stack straight back). Run now still goes ahead.
- A stack's Value and Burden now show the whole stack's figure with one item's in brackets ("Value 22 (1)") on the selection card, the item panel and the ItemInfo chat line.
- AC2 bodies: a helm that shows the face no longer brings AC1's face back over your AC2 face; a collar or neckline is moved to sit on AC2's neck instead of standing up round the jaw.
- AC2 bodies: a hat or helm is centred on your AC2 head (it came out off to one side).
- Thread gems tab: the game says herbs add a reward bonus (experience, luminance or loot), so an herb is only credited with the reward effects of a pressing and the other components with the rest.
- Mule buffs: "N spells cast on the mule" is said once a round, not again each time the last spell is asked for again.
- Chat: "You gain N points of health due to casting ..." (Vitality Siphon and the like) and "Your Mule gains N points of ..." are coloured as healing.
- A chest or corpse with a long list keeps its scroll position as things are looted instead of jumping back to the top.
- Thread gems tab: powders steer the salvage material (the game says so), so the salvage/Affinity effect is credited to powders, the reward effects (experience, luminance, loot) to herbs, and the rest to the other components.
- Thread gems tab: talismans only strengthen another modifier (the game says so), so they're no longer credited with a pressing's effects; the pick shows what a talisman does.
- AC2 bodies: the sawtooth flared collar at the neck under armor is gone (the neck is a clean column going down into the neckline, with partly covered skin pushed in under the armor); the back of the head is no longer cut away by a cloak or shoulders when you wear a hat; hair below a hat's rim shows.
- Item panel: a cloak shows "Weave of <skill>" and what the weave gives at its level (nothing at level 0) instead of a set of pieces.
- Thread gems tab: potions reroll the weakest modifiers (so make the gem tougher) and have no effect of their own to credit.
- AC2 bodies: the neck/shoulder-top skin is softened under armor (pushed in under it, a clean neck column) so the sawtooth collar is gone with your vest too; the hair under a hat loses stray strands past the sides of the skull.
- AC2 hair under a hat: cut only by what's above the hat's rim (no more ragged fringe of spikes along it).
- AC2 hair under a hat: only the hair at the back of the head shows (the strands at the front and sides hung along the jaw like a beard); the neck column is narrower so it no longer overlaps the armor's collar.
- AC2 bodies under a hat: the hair kept is now truly the back of the head (it was the front, which hung along the jaw like a beard and left the back of the head see-through); the neck is a clean 5 cm column with no skin triangle lying over the front of the armor.
- AC2 bodies under a hat: the sides and back of the hair stay (the AC2 head is only a face, the hair is the rest of the skull - removing the side hair left the side of the head see-through); only strands out past the skull and the front hair hanging below the middle of the head go.
- Vendor and vault wares: each ID request and the server's answer is now written to the client log ([id] lines), to find why a vault item sometimes gets no ID.
- Armor numbers only turn green when the item's magic can work: not while you're short of its Arcane Lore or activation skill.
- Spell Options: the Item row now goes by Impenetrability and the Life row by Armor Self (they were showing the mastery spells, which are Creature spells).
- Mana siphon destroyed a ring just taken off (it held 1,481 mana, no rule wanted it). It now only drains items the looter picked up for that purpose - never anything else in your packs, and never gear that was worn.
- Taking off a weapon, ammo or other worn thing into a full pack made it vanish from view until the next login (ACE takes it off first, finds no room, and puts it back in the main pack without telling the client). Now a pack with room is found first (main, then side packs), and with none the thing stays on and says 'Your packs are full'; plugin moves of worn gear (off hand, ammo swaps) go the same way. If the server refuses anyway, the item is shown in the main pack, where the server keeps it. Reported by a player on Infinite Leaftide.
- DreamWeave pets: your summoned pet's and the mule's hit lines ("a character's Mule hits X for 81 damage!", no [Pet] in front) are now pet damage - coloured by the Pet damage chat colour (they were coloured as your own melee), caught by the 'Pet status and damage' chat filter, and counted for the pet-hit timer, pet-only kills and pet summoning's 'pet is fighting'.
- Commas in pet damage (Pets > Settings) now also apply to DreamWeave's pet and mule hit lines, which have no [Pet] in front.
- Session stats: your pets' hits (ILT's [Pet] lines and DreamWeave's own pet/mule lines) were counted in the 'DoTs (estimated)' share, because that is the monster health taken minus the hits it recognised. Pet damage is now its own source and taken out of the DoT estimate.
- Top off by drain: the drain was only considered once a monster's debuffs were all up, so with debuffs being recast it never fired. It now goes ahead of the debuffs whenever health is between the two lines and a monster is in reach.
- ACGodot: when the last packet of a burst from the server was lost, it wasn't asked for until the server next sent something. The server's plain acknowledgements say how far it has got, so it's now asked for right away.
- MelkTank metas: 'Distance to any route point' from a VTank meta was always true. It's read, and saved, the way VTank writes it.
- MelkTank metas: 'Get MT option' gives the option's real value (attackdistance and the like came out as 0), and 'Set MT option' takes a number or any expression, not just a $variable read as on / off.
- MelkTank routes: a VTank .nav with an old-style portal waypoint no longer has every step after it read wrong. The waypoint is kept as a point.
- MelkTank routes: a .nav written from a route says whether a step uses a portal, an NPC or a container (every one was written as a portal).
- ACGodot: a monster that had died without the server's word of it reaching us turned into a yellow NPC and stood there for good. It's now asked about twice and taken off the screen.
- ACGodot: weapons with a rend, Critical Strike or Crippling Blow, and rares, no longer get the blue magic outline on their icons - it covered the coloured background that says which one it is.

## 2026-12-21 - Every server its own data, the Drift Network map, the stock world's portals
*Builds: ACGodot 859, MelkTank 1004, MelksQB 77*

**Added**
- Every server now has its own data, by the server's own name. MelkTank keeps a server's monsters, dungeon names, zone landblocks, item ranges and zone mods in Servers/<server name>/ in its folder; MelksQB keeps the travel network and portal bots the same way; the game keeps the map's own points and the levels past 275 per server. What you learn on one server no longer turns up on another, and a server you've never played starts from the stock world alone. Your existing files are brought over the first time you log in to a server you've played before (nothing is deleted).
- The travel network starts from the stock ACE world: all 4,516 placed portals with their exact spots, destinations and level limits (MelksQB's Travel/ace_portals.xml), under what each server teaches. The map shows them inside dungeons too.
- MelksQB: '/ga gone <name>' hides a stock place or portal that isn't on this server and '/ga back <name>' brings it back; a portal found standing where the stock world has a different one replaces it on that server only.
- The map names a dungeon from MelkTank's Locations list when you've named it, else from the stock portal that leads into it.
- MelkTank DreamWeave > Classes: 'Buy the planned ranks here' - with a class trainer's window open it buys the ranks you've picked that the trainer sells, one at a time, lowest tier and rank first, and answers Yes to each "Learn ...?" (in the retail client the Yes is yours to click). Learned ranks show as bright pips, planned ones blue; 'Clear the plan' takes the planned ones back.
- MelkTank Support (DreamWeave): 'Their mules too' - the mules of the fellowship and of the player you follow are healed as well, after the people themselves. (Other players' ordinary pets can't be healed: the server turns the spell down.)
- Vendor window: Ctrl + click on one of your things puts every one you carry of that name on the sell row (healing kits, lockpicks, a pile of the same trophy); Ctrl + click again takes them off.
- MelkTank Patrol: Levels. The dungeon's levels are listed in the patrol's options (Top / Middle / Bottom ...): untick one to leave it out, or pick a quest flag so it's left out once that kill task is done - the count is read from the server every 5 minutes and counted on from the kill lines in between. A left-out level is still walked through to reach the others. 'Fill in for this dungeon' sets The Iron Sill's four tallies; '/mt patrol levels' lists them in chat. Saved with each patrol.
- MelkTank (ACGodot): 'Step to where the monster can be seen' (Combat, on by default). When everything in range is behind a pillar or other obstacle, the character steps to the nearest spot it can walk to that has a clear line - sideways first, then the monster's own row or column - and casts from there. At most three tries per monster in 30 seconds, never more than the set distance (8 m) from where it began, never while a heal is due.
- Loot editor (the in-game Loot tab and the standalone Loot Editor): a 'Not In Use' requirement, in the Item group - the rule doesn't match what you're wearing or wielding, the weapons on your Weapons list, or the essences on your pet list. For a Sell rule that should leave the pets you use alone.

**Fixed**
- DreamWeave: the Drift Network (the Town Network's landblock in realm 1) and the Town Network were drawn as one map with both sets of portals. The map now knows which realm you're in, shows them as two maps and names each. The markers that had been put on the wrong map are cleared once and come back on the right one as you pass them.
- MelksQB named a dungeon's version after the last portal it looked at, not the one you came through, and could file a portal under the wrong version when it was seen before the server said which version you were in.
- Every server that wasn't Infinite Leaftide or DreamWeave shared one travel file and one set of map points; the levels past 275 learnt on one server were used on all of them.
- The game told plugins the host name for the first seconds after connecting, which made a second set of folders for the same server; it now remembers the server's own name.
- A fourth pass over the code review's small findings: 68 applied (caches, dead code out, per-frame work skipped when nothing shows, the Linux game-files folder looked for in more places).
- DreamWeave: the combat mule had no health bar over it. The server marks it as a player (with no owner), so it got a player's name tag; it now gets a pet's tag and, with plates on, its health bar. A /mule the server refused as too soon after another vault command is tried again.
- MelkTank DreamWeave > Classes didn't read every ability from the server (the Enhanced skills, such as Enhanced Void Magic, were left out), so its points didn't add up. It reads the plain /abilities list by name now, and each "You learn ..." line as it comes.
- Item card: a wield requirement on a base skill ("Base Void Magic 355") was checked against the buffed skill. It's held to the base as the server has it now - no spells, but with what the server adds itself, such as DreamWeave's Enhanced class skills (learnt from "Your base ... skill is now N" and from the class abilities MelkTank reads) - and shows red only when you're really short. The skill's tooltip shows the same base.
- MelkTank healed at full health on every visit to DreamWeave's marketplace: a character there has the very server id MelkTank keeps for "you" (the first character made on a server), with 99,999 health, and its health was read as your own maximum. That character now gets an id of its own everywhere (health, metas, the fellowship leader).

## 2026-12-21 - Healing others, mule buffs, restock when full, level VII spell names, a big clean-up
*Builds: ACGodot 851, MelkTank 989, MelksQB 72*

**Added**
- MelkTank Support (main page, ACGodot only): heals the fellowship and the player you follow - health, and stamina and mana if ticked - with the smallest level of Heal / Revitalize / Mana Boost Other that fills what's missing, or Infuse when they're dropping fast. A Priority box for each puts it ahead of everything but healing yourself; sliders set when. The followed player is looked over quietly once a second for their real health, stamina and mana.
- MelkTank Follow: 'Heal them' and 'Priority' boxes beside Follow.
- MelkTank Mule (DreamWeave): 'Priority' for its heal (after you, the player you follow and the fellowship), and 'Buff the mule': automatic or 'Buff now' (calls it first), with Life, Item, attributes, defenses and the masteries you pick.
- MelkTank Restock: 'or when the packs are nearly full', with how many free slots count as nearly. The trip waits until nothing is attacking and goes to peace mode first (the marketplace gem needs that).
- MelkTank Patrol: Buffing / Looting / Summoning boxes saved with each patrol, switched on once it reaches the dungeon; the dungeon's version (v:1 ...) shown and kept; 'Then walk route' can be 'auto: its own way to the portal', which goes round walls to the portal you picked.
- Level VII spells with names of their own (Adja's Gift, Oswald's Boon ...) are known as level VII of their family wherever MelkTank picks a spell by level. '/mt spell <id or name>' shows what's known about a spell.
- Clicking a fellow in the Fellowship panel selects them.
- MelkTank: 'Only scrolls I can learn' now works in the retail client too.

**Fixed**
- A 200 ms stall every 5 seconds while MelkTank's buffing was on (it asked 'do I know this spell?' a hundred times, and each ask sorted the whole spell table).
- Burden capacity read the wrong augmentation (Clutch of the Miser instead of Might of the Seventh Mule) and four of its seven copies left the augmentation out; there is one formula now.
- On a server, every landblock still built the offline monster spawns (never shown, never freed), and the 27 MB spawn file was read at start-up.
- The map redrew its whole base layer ten times a second; skill and spell lists were sorted again on every look-up; landblocks, dungeon cells and palettes were read from the dat files over and over; the Decal stand-in ran every frame with nobody listening.
- MelkTank: routes in a sub-folder didn't load on Linux; the meta function wobjectisvalid[] was false for everything in the world on ACGodot; 'pet only' monsters and the smooth-steer time weren't saved; a loot error right after each plugin reload.
- The spellbook's Active tab never counted down; the first import of MelksQB's map points lost their notes, dungeon map and height; the Windows client was missing five rendering settings the Linux one has; a trip whose portal isn't where you are now says to set a recall.
- Under the hood: MelkTank and MelksQB now compile one shared copy of their common code (plugins/Shared - in both source zips as Shared/), MelksQB's unused bounty tracker is gone, and several hundred smaller repeated look-ups and duplicated helpers were merged or cached.

## 2026-12-21 - Colosseum doors, level VII scrolls, Spell Options, vitae, running in circles
*Builds: ACGodot 826, MelkTank 953, MelksQB 64*

**Added**
- Vitae now shows on the character sheet, read from the server's own penalty.
- Spell Options: when the spell for a level isn't known, or you lack its components, the panel says so in yellow and works out the chance from your best other spell of the school (so level VI and VII show once you can cast them).
- MelkTank: the '/quests' stamp answer ('Received: ...') is shown on the DreamWeave tab and kept out of the Main chat.
- MelkTank Buffs: dying clears the Creature Mastery timer unless you have the Enduring Enchantment augmentation.

**Fixed**
- The Colosseum's arena doors ('Arena 7' to 'Arena 18'): the server marks them 'ignore collisions' and the game treated them as solid, so the run up to one stopped 1.9 m short and the server never took the use. You now walk right up to them and through.
- Running in circles round a corpse (or any run-up to use something): a sky error thrown every frame cut the rest of the frame short, so the run up never ended. The sky no longer breaks when a Dereth day comes round again, and its errors can't cut the frame short.
- Monsters that stand still at their doors (the Doorheld guards in the Drift dungeons) were coloured like NPCs and left alone; they're monsters again and auto-targeted.
- MelkTank: level VII scrolls (and any unidentified 'Scroll of ...') weren't picked up by 'loot spells I don't know' - the spell is now worked out from the scroll's name, and 'only ones I can learn' counts your buffed skill.
- MelkTank Combat: a monster that resists a spell is no longer treated as blocked and given up on.
- MelkTank: clicking the DreamWeave tab froze or crashed the game when an ability's text held a '%'.
- Tou-Tou and other places: stacked duplicate NPCs - the game now asks the server which of the same-named NPCs standing together is real.

## 2026-12-20 - Mana siphon, richer hover tips, patrol down pits, Marae Lassel quests
*Builds: ACGodot 820, MelkTank 944, MelksQB 64*

**Added**
- MelkTank: 'Mana siphon' (Items > top up gear mana). It loots unflagged gear holding more than a set amount of mana (1000 to start with) and drains it into an empty mana stone, keeps your stones full, and tops up worn gear from a charged stone when it falls below the percentage you set.
- MelkTank Patrol: 'Jump down pits when there's nothing left to walk on this level' (Nav > Patrol options, with a depth limit). For dungeons that start you on a ledge: once every room on the level has been seen it walks to the edge of a pit and does a small jump down, into an area that has rooms of its own to walk (not a closed pit-trap pocket). It only goes down.
- MelkTank: a monster row can have a 'level' condition (for example 'low level: streak only').
- MelkTank Mule: it isn't summoned in vendor areas (the Marketplace 016C and 01F5, Town Network 0007, Drift Network - a list you can add to or take from), and a 'Keep it out even with no pet summoned' option.
- Hover tips: the mana stored in a mana stone, the mana on worn and equipped items, the uses left on lockpicks, healing kits and pets, and a pet's requirements in green when met and red when not. A cloak's set shows as its weave (for example 'Weave of Mana Conversion I'). The game's second hover tip is now only shown when Display 3D Tooltips is on.
- Item ID panel: the raw-data section now also lists what the dump has that the panel didn't show (names and ids for spells, the client's own working-out of tier, protections and notes).
- MelkTank Travel: a 'Not here' button when a portal step isn't there any more, and it is noticed automatically too - the step is marked unusable and the route goes another way.
- A /where chat command: your cell, position in the landblock and height.
- MelksQB (DreamWeave): the Marae Lassel guide is in the quest list - all 12 Bluespire quests with full walkthroughs and which ones chain, the six Bluespire Ladder depths, hunter camps, treasure maps and Tepano's crest.

**Fixed**
- MelkTank: a second flashing arrow no longer shows during a MelksQB travel route.
- MelkTank Pets: no more repeated 'no Encapsulated Spirit' messages while a pet essence is recharging.
- An item whose ID panel stayed empty now writes why to the warnings log instead of nothing.

## 2026-12-20 - Patrol a dungeon, item timers, Colosseum arena doors from 1.5 m
*Builds: ACGodot 808, MelkTank 915*

**Added**
- MelkTank: a new Nav mode, 'Patrol a dungeon'. It reads the dungeon's rooms from the game's own files and walks them door to door, going down every side branch longer than the length you set (loops and ways on are always walked), fighting what it meets (combat held until close, like Hunt, if you tick it) and starting another lap when it has been everywhere. Settings: dungeon (or whichever you're in), minimum branch length, run to monsters up to N m (0 = only fight what comes near), combat holds, rest below %, give-up time, line up on doorways, and what to do after a lap.
- MelkTank Patrol: 'Open shut doors' and 'Pick locked doors'. A door it won't or can't get through (off, an unpickable lock, 4 failed picks, no lockpicks, a door that won't open) leaves the way past it out of the patrol; it comes back on the next lap, or when a lockpick turns up in your pack.
- MelkTank Patrol: it lines up on each doorway (a point in front, straight through, a point beyond) so it doesn't catch the edge of a cave room's slope, and goes back to the middle of the room to line up again when it gets stuck.
- Map: the patrol path as a purple line in the dungeon's map (dimmer where it has been, grey where it's left out, a brighter line for the way it's going now), with dots for the doors it knows - green it can go through, blue locked, red it won't or can't. The level dropdown shows each floor's part. Nav > Patrol: 'Show the patrol path on the map'.
- Anything with a timer on it - a Colosseum ticket stub, for one - now shows 'Time left' (and the time it goes at) in its details.

**Fixed**
- The Colosseum's arena doors ('Arena 1' up to 'Arena 18', any 'Arena' and a number) are now used from 1.5 m, running right up to the door, instead of from 3 m away.
- The use log now says how far you were from a thing, its box and the server's use radius when asking the server to use it, to help track down doors and portals the server refuses.
- MelkTank: buff timers carry over a hot reload, so it doesn't rebuff everything each time.

## 2026-12-19 - Gateways drawn as AC2's swirl, Loot QB stamps skips stamps you have
*Builds: ACGodot 767, MelkTank 883*

**Fixed**
- Gateways players cast are drawn as AC2's portal swirl (purple with gold) like the portals of the world, not AC1's white swirl. They follow Options > AC2 > 'Portals as AC2's swirl'.
- MelkTank: 'Loot QB stamps' no longer loots items for QB stamps you already have. A repeatable quest's stamps go back on MelksQB's wanted list when its timer runs out, and the looter took them again; now only a stamp that isn't in your have-list counts, checked for each stamp an item can give (one item name, such as the Gromnie teeth, can match several).

## 2026-12-19 - A start that hangs turns AC2 off by itself
*Builds: ACGodot 765, MelkTank 881*

**Added**
- If the last start never got going (the game ran 20 seconds or more without drawing 30 frames, and was shut - stuck on the Godot logo), the next start leaves AC2's models off, saves that, and says so in the chat. Options > AC2 > 'Use Asheron's Call 2's models' turns them back on; a start that hangs again turns them off again.

## 2026-12-19 - Landscape twice as far, start-up trail says where a stuck frame is
*Builds: ACGodot 762, MelkTank 881*

**Added**
- Options > Video > Landscape now goes to 16 landblocks (3,072 m), twice its old limit of 8. Far out it takes a lot of memory and graphics work: lower it if the game slows. The camera sees as far as the land goes.
- When no frame has run, the start-up trail's heartbeat line also says what the game's code was doing and the last things it did, so a stuck first frame can be located.

## 2026-12-19 - Distant land twice as far, spell bar fits its panel, richer start-up trail
*Builds: ACGodot 760, MelkTank 881*

**Added**
- Options > Video > Distant land now goes out to 30 landblocks (5,760 m), twice as far as before. The camera sees as far as the distant land goes; out past 20 landblocks the land is drawn at every other height point, where the difference can't be seen.
- The start-up trail (logs/startup.txt) also records the graphics card and driver, and for the first 90 seconds a line every 2 seconds with how many frames the game has run - to tell a game that is stuck from one whose window isn't being shown.

**Fixed**
- Spell bar (modern interface): the row of slots could run past the edge of its panel and cut off the Cast button on windows with more padding. The row is sized from the room it really has.

## 2026-12-19 - Start-up trail, smoother distant mountains
*Builds: ACGodot 754, MelkTank 881*

**Added**
- A start-up trail, logs/startup.txt beside the game: a line for each step of starting up (AC2's files, data files, landscape, objects, player, windows, plugins, sky) and for the first frame, written as it happens - so a game that never gets past the Godot logo says how far it got. Until the first frame it adds a 'still waiting, last step: ...' line every 5 seconds.
- Options > Video: 'Distant land in full detail' (on by default): the distant landscape at every height point (24 m) instead of every other (48 m), eased across landblock edges with softer lighting, so steep far-off mountains are rounder and less blocky.

## 2026-12-19 - AC2 night sky edge, AC2 files applied when ready, start-up timing in the log
*Builds: ACGodot 748, MelkTank 881*

**Added**
- The log now says how long AC2's files took to open and how long applying them took ('[ac2] portal.dat opened (index read) in N ms', '[ac2] applied (textures N ms, objects made again N ms, ground layers N ms)'), to track down a slow start.

**Fixed**
- AC2 sky: the teal glow at the horizon no longer starts with a step: the faintest pixels of a fade were thrown away below 1% opacity, which after the screen's colour curve left a visible edge about ten levels bright. It fades in from black now.
- AC2's trees, rocks and ground textures are applied when AC2's files finish loading in the background, not only when a setting changes (on a slow disk they could be missed until then).

## 2026-12-18 - Launcher: start without AC2's files; weapons in AC2 Umbraen hands
*Builds: ACGodot 744, MelkTank 881*

**Added**
- Launcher: Settings > AC2 > 'Start ACGodot without AC2's files'. For a game that won't start, or starts very slowly, with AC2's files installed: it starts as if they weren't there (the game's own AC2 options stay as they are and do nothing). Untick it to have them back.

**Fixed**
- AC2 Umbraen: a held weapon is turned against the AC2 hand from how the two hands stand at ease, worked out once when the body is made, instead of from the pose of whichever stance it was picked up in (a wand, staff and bow each came out differently wrong, so no one set of Grip sliders suited them). The Grip sliders (Options > AC2) should be left at 0 and nudged from there.

## 2026-12-18 - Game starts without waiting on AC2's files, smooth night sky, Umbraen size
*Builds: ACGodot 741, MelkTank 881*

**Added**
- Options > AC2 > Sky: 'Star brightness' and 'Cloud layers' sliders.
- Options > AC2 (Umbraen): six 'Grip' sliders to move and turn a weapon held in an AC2 Umbraen's hand until it sits right (still being worked on).

**Fixed**
- The game could sit on the Godot logo for a long time after AC2's files were installed: AC2's two big data files (about 1.5 GB each) had their indexes read on the main thread, which a slow disk or an antivirus scan stretched to minutes. They are read in the background now and the game starts at once; AC2's things appear when that's done. The log says how long each took ('[ac2] portal.dat opened (index read) in N ms').
- AC2 sky: the teal glow at the horizon showed wavy, pixelated rows along its edge (its picture has only 16 levels of opacity, with dither between them, stretched over the whole sky). It's a smooth fade now, worked out from the true height of each point of the sky.
- AC2 Umbraen: the body is drawn at its natural size beside other people (it came out about one and a half times too big), and your hands are drawn at your sides.

## 2026-12-18 - Combat-mode freeze fix, sky smoothing, launcher remembers its size
*Builds: ACGodot 720, MelkTank 881*

**Added**
- Launcher: it opens where and how big you left it, and the Settings panel keeps the size you drag it to.

**Fixed**
- The game could freeze, and be lost, when entering magic combat mode (the log shows 'spell bar fill' over and over, then a frame several seconds long): remaking the spell bar changed its height, which remade it again every frame. It is now remade only when its width changes.
- AC2 sky: the clouds, horizon glow, ring, moon and sun are drawn smoothly instead of as blocks, the edge of the cloud layer fades out instead of ending in a hard line, the red ring's speckle is softened, and a dark sky no longer shows wavy bands (debanding).

## 2026-12-18 - Launcher no longer freezes, hide the interface, Umbraen (AC2) body, Tinker bag list
*Builds: ACGodot 711, MelkTank 881*

**Added**
- Hide the whole interface with Scroll Lock (change it in Options > Keyboard > ACGodot, 'Hide / show the whole interface'): every window, the chat, the HUD, plugin windows, name tags and target marks go, only the 3D picture is left. Press it again to bring it all back.
- Options > AC2 > AC2 Umbraen (off by default, still being finished): your own character is drawn as AC2's body too, with the hair style you picked, your skin and hair colours, and walking, running and side-stepping. Weapons are not yet in the hands and there is no fighting stance.
- MelkTank Tinker: an 'x' on a bag row hides that bag from the list ('show hidden' brings them back), so the Bag of Gumdrops can be taken off it.
- MelkTank Organize: a 'leave alone' box - items whose name matches (for example Gumdrops) are skipped when sorting. In any name pattern, '&-part' now means 'and not part' (Bag of&-Gumdrop keeps Gumdrops out of the Bag of group).

**Fixed**
- Launcher: the window no longer stops answering ('Not responding' in the Task Manager) every few seconds, even with no game running. It asked each ACGodot account's game for its status on the window's own thread, and with no game running those calls waited on timeouts; it now reads them in the background.
- MelkTank Tinker: the plain 'Vengeance' bag row (no type) is gone - it never showed anything.
- A full pack now shows the server's 'Unable to put ... into container' message alone, without 'The server wouldn't do that' after it.
- A MelkTank window could not be folded while its page was scrolled: clicks on a plugin window's title bar now always reach it.
- AC2 sky: the ring is softer.

## 2026-12-18 - Launcher certificate fix, Umbraen (AC2), examine data dump, slider wheel
*Builds: ACGodot 668*

**Added**
- Options > AC2 > AC2 Umbraen (off by default, still being finished): Umbraen players and Umbris / Panumbris Shadows drawn with AC2's human body cut off at the waist, an AC2 head and hair, and your skin and hair colours. AC1 gear on top isn't lined up with the AC2 body yet.
- Options > Debug > Raw data in the examine panel: every raw quality of an item or world object, sorted and coloured, with the enum names, its position, landblock and cell.

**Fixed**
- Launcher: on a PC that doesn't trust GitHub's certificate chain (Setup checklist 'CERTIFICATE_VERIFY_FAILED ... unable to get issuer certificate' when upgrading Godot), downloads now retry through Windows' own downloader, which uses the system certificate store. The certificate is still checked.
- Options sliders no longer change with the mouse wheel (click or drag only).
- Vengeance bags (and other items the server refuses to merge) can now be put into a pack that already has one: the client tries again as a plain move when the server says the stacks can't merge.

## 2026-12-18 - AC2 snow ground, Travel routes out of the Town Network
*Builds: ACGodot 622, MelksQB 52*

**Fixed**
- AC2 terrain textures: snow showed a grid of dark lines across hills and slopes (its picture is dark at the edges); it uses one that repeats evenly now.
- MelksQB Travel: from the Town Network hall it could plan a route through the Weakened Vault Sewers' Surface portal (the next landblock, at the same coordinates) that can't be walked to - landblocks known for certain (your own, learned portals, where gems and recalls land) are no longer counted as the same place as their neighbours.

## 2026-12-18 - AC2 sky and weather, fellowship and monster health fixes
*Builds: ACGodot 620, MelkTank 877*

**Added**
- AC2 sky (Options > AC2 > Sky > AC2 Sky): AC2's own sky - its dome, stars, sun, moon and clouds for the time of day, with its fog colour.
- AC2 weather (Options > AC2 > Sky > AC2 Weather): AC2's storms - rain that leans with the wind, with the fog closing in - in place of the rain, snow and mist sheets. No rain indoors, and 'Disable Most Weather Effects' still turns it off.

**Fixed**
- MelkTank on ACGodot: 'Fellows' kills too' never looted a fellow's kills - it knew you were in a fellowship but not who was in it. It now takes the fellows, leader, open and locked from the game's own fellowship record.
- MelkTank on ACGodot: monsters' health and max health from an appraisal weren't read (used by max-health learning, Healer, DoT timer, Dex and the weapon comparison) - they come from the game's own appraisal now.

## 2026-12-17 - Info panel, spell lists, camera settings
*Builds: ACGodot 609*

**Added**
- Character (Info) panel: born date, time played, deaths; natural and drain resistances and regeneration bonus; chess rank, fishing skill, melee and ranged mastery. The opacity slider and fold button are gone from it.
- Spells > Active: click Name or Time to sort, click again to reverse.
- Spells > Components: grouped under headings by kind (scarabs, herbs, powders, potions, talismans, tapers).
- Options > Character > Camera: camera stiffness, camera adjustment speed (both at 100% as it always was) and 'Align camera to slope'.

**Fixed**
- /saveui and /loadui now keep the windows that were shut when you saved - the inventory's size and position, the other side panels and the pop-ups.

## 2026-12-17 - Ctrl + drag fix, build shown in the launcher
*Builds: ACGodot 606*

**Added**
- Launcher: the installed build (ACGodot's, or MelkTank's if ACGodot isn't installed) at the bottom of the main page.

**Fixed**
- Ctrl + drag no longer carries off the HUD piece behind a plugin's window (MelkTank's loot window, say) - the window moves by its own drag; closing a window mid-drag stops the drag cleanly.

## 2026-12-17 - Wait for the corpse after a kill
*Builds: MelkTank 875*

**Added**
- MelkTank: Basic > Looting - 'After a kill, wait for the corpse before moving on' with a wait in ms (1500 to start with). With Looting on, nav (a route, hunting, approaching) holds that long after the last monster dies so the corpse can be looted; fighting on is never held up, and the wait ends once the corpse is being looted. /mt set LootWaitOn, LootWaitMs.

**Fixed**
- Single kills on a route no longer leave the corpse behind with the loot still on it.

## 2026-12-17 - Panel effects, spell bar freeze, chat bar
*Builds: ACGodot 603*

**Added**
- Static panel effects: flickering torchlight on the stone textures, heat in the iron's rivets (in the effect colour), a glint passing along the oak's brass studs, and an 'Effect frequency' slider for all of them (smoke lightning, obsidian veins too).
- Smoke panel: the chat's box stays straight (no billowing cut into its top); a few wisps drift over its top instead, thin enough to read through.
- Launcher: the What's new button is on the main page under the title; its window opens above Settings and scrolls.

**Fixed**
- The game could freeze when scrolling a long spell tab (each scroll step remade the whole bar several times in a frame).
- The chat's input box now reaches the Send button at any chat width.
- The combat bar's outline no longer shows when the bar is turned away (Animate the combat bar).
- MelkTank pages in the game's panels: a slimmer scroll bar.

## 2026-12-17 - Rebuff fix, scroll bars, old-name search
*Builds: ACGodot 591, MelkTank 874*

**Added**
- Tools search: old VTank, UtilityBelt and MagTools names (vsense, vtank, ub, magtools, autovendor, navigation ...) list the page that covers them under 'Where it is now', with a button to open it.
- MelkTank pages in the game's panels show a scroll bar when they're longer than the panel.

**Fixed**
- Rebuff with /rebuff: with 10,000+ QB it could still cast one by one when the saved QB was old or never read - it now asks /qb first and waits for the answer.
- Meta setmotion (forward, turn, strafe, walk) no longer depends on the default movement keys, so it works with remapped keys.

## 2026-12-17 - Panel edges, orb chains, lifestones, Ctrl + drag
*Builds: ACGodot 589*

**Added**
- Ctrl + drag moves any window (left button), Ctrl + right drag sizes it - the HUD's panels and pieces, the game's own windows and the chat, locked or not.
- Static panel 'Left edge' choice: Steps, Continuous to the chat, Diagonal (45 degrees) or Fallen - a 3D heap of distinct broken bricks, rocks, shards or planks (each lit from the upper left with its shadow, spilling out toward the screen's edge), or, for smoke, tendrils rising from it.
- Static panel: chain buttons above the health and stamina / mana orbs - one links them (they line up, keep their distance and move together), the circled one makes their sizes match.
- Smoke texture: a soft, drifting, wispy fade for its top, its slope and above the chat (sliders: edge position, fade distance, raggedness, wispiness, tendril length, drift), lit like rolling smoke, and a tendril hanging over the chat's corner.
- Smoke / stone / iron / obsidian / oak panel edges are drawn on the GPU, not rebuilt every frame.
- Launcher: 'What's new' (Settings > Updates), and after an update a list of everything changed between the build you had and the one you have now.

**Fixed**
- Lifestones: the client now walks right up to one before using it (the server needs you within 2 m, and checks again after the animation).
- The cast bar can be made shorter, and the chat can't be made narrower than its tab buttons.
- A client could run out of graphics memory after a few minutes with the smoke panel on (its edge was remade every frame).

## 2026-12-17 - Static bottom panel
*Builds: ACGodot 571*

**Added**
- Static bottom panel (Options > New GUI settings; modern interface): one textured panel along the bottom - a frame round the chat, then the health orb, the spell / melee / missile bar, the stamina and mana orb, the combat and Info buttons and the item bars. Six textures: dark stone, light stone, black smoke (with an effect colour for its lightning), riveted iron, obsidian veins, dark oak.
- The melee and missile bar (power slider, Repeat Attacks, Auto Target, hit height) sits in the middle in the cast bar's place and size - one place for all three. Optional 'Animate the combat bar': it flips over into the texture when you leave a combat mode and back in when you enter one.
- Unlocked (the radar padlock): drag the panel's top edge for its height, the chat by its edges or corners, the bars by their top-left corner and size them by the bottom-right, the orbs (kept at least half over the panel) and the buttons anywhere. Everything is kept apart from your usual layout.
- Radar blue walls: 'Start over when you leave the dungeon' option.

## 2026-12-17 - Rebuff, weapon headings
*Builds: ACGodot 563, MelkTank 872*

**Added**
- MelkTank (Infinite Leaftide): 'Rebuff with /rebuff' - a full rebuff sends the server's /rebuff once you have 10,000 QB (once a minute); 'Rebuff when new armor is equipped' recasts the banes, or /rebuff, after a wait you set (45 s to start with).
- MelkTank: 'Also to chat' for Dump value (Debug).
- Weapon cards read 'Piercing Melee Damage (Reedshark Slayer)' - element, melee or missile, then the slayer (casters too).

## 2026-12-17 - Ratings, pets and on-death switches
*Builds: ACGodot 557, MelkTank 870*

**Added**
- MelkTank: Nav and Meta checkboxes in the on-death list (Combat / Buffing / Looting / Summoning / Nav / Meta), with the /mt set command for each in its tip.
- Pet essences: every rating always shown, in one order, 0 where it has none - Damage, Damage Resist, Crit, Crit Damage, Crit Damage Resist, Crit Resist, Heal Boost, Vitality - and the potency stored (hover, chat and the item card).

**Fixed**
- The hover card showed a Crit rating on weapons and armor that only had Crit Damage.

## 2026-12-16 - Pages per server, radar tunnels, examine key
*Builds: ACGodot 551, MelkTank 866, MelksQB 50*

**Added**
- Radar: in dungeons the walls of the tunnels you've been down are drawn blue (Options > Gameplay > Interface; on by default).
- A key to examine the selected item (Configure Keyboard > UI, under Pick Up Selected Item; blank until you set one).
- MelkTank and MelksQB now only show pages and tabs that belong to the server you're on (no DreamWeave tab on Infinite Leaftide, no Catch / Dex or Tinker bag work elsewhere).
- MelkTank: a 'Check /pets' option (Pets > Settings) to turn the /pets checks off.
- MelkTank: Lum page on DreamWeave.
