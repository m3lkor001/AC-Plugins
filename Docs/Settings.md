# MelkTank settings

Generated from the source of MelkTank b1239. Every setting can be set in the window, or from the chat box with
`/mt set <Name> <value>` (`on` / `off` for switches) and read back with `/mt get <part of the name>`.
`/mt navset` is the same but is put back when Nav is switched off (for a meta's start state).

The default is what a new character starts with. Where the window's hover text says more, it's shown as the description. A blank default means the setting has no fixed starting value (it comes from the server, a list or a profile).

Settings are saved per character, per server, in `Settings/<Character>/`. A running character picks up most changes at once; a few (profiles chosen at login, the window layout) are read when you log in.

## Sections

- [Basic - Items](#basic---items)
- [Basic - Looting](#basic---looting)
- [Bounties](#bounties)
- [Debug](#debug)
- [DreamWeave - Mule](#dreamweave---mule)
- [Items - Charms](#items---charms)
- [Items - Inventory](#items---inventory)
- [Items - Organize](#items---organize)
- [Items - Vendor](#items---vendor)
- [Loot - Profiles and options](#loot---profiles-and-options)
- [Main](#main)
- [Main - Dispel](#main---dispel)
- [Main - Fellowship Options](#main---fellowship-options)
- [Main - Pet Options](#main---pet-options)
- [Main - Support](#main---support)
- [Monsters](#monsters)
- [Nav](#nav)
- [Nav - Hunt an area](#nav---hunt-an-area)
- [Nav - Meta](#nav---meta)
- [Nav - Patrol a dungeon](#nav---patrol-a-dungeon)
- [Nav - Restock](#nav---restock)
- [Nav - Shown in the world](#nav---shown-in-the-world)
- [Pets](#pets)
- [Pets - Settings](#pets---settings)
- [Session - Bank](#session---bank)
- [Settings - Advanced - Ghost monsters](#settings---advanced---ghost-monsters)
- [Settings - Advanced - Mag-Tools replacement](#settings---advanced---mag-tools-replacement)
- [Settings - Advanced - Server](#settings---advanced---server)
- [Settings - Advanced - VTank replacement](#settings---advanced---vtank-replacement)
- [Settings - Areas](#settings---areas)
- [Settings - Chat](#settings---chat)
- [Settings - Debuffs / DoTs](#settings---debuffs--dots)
- [Settings - Debug](#settings---debug)
- [Settings - Debug - Timing - where MelkTank's time goes](#settings---debug---timing---where-melktanks-time-goes)
- [Settings - Default Attacks](#settings---default-attacks)
- [Settings - Healing Options](#settings---healing-options)
- [Settings - Item Hover](#settings---item-hover)
- [Settings - Items](#settings---items)
- [Settings - Memory](#settings---memory)
- [Settings - Mini control window](#settings---mini-control-window)
- [Settings - Spell Duration](#settings---spell-duration)
- [Settings - Spell Options](#settings---spell-options)
- [Settings - Support](#settings---support)
- [Tracking - Settings](#tracking---settings)

## Basic - Items

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `LootChests` | Loot chests | false |  |
| `TrackPickup` | Pick up tracked items in loot range | false | Items on the ground found by Tracking > List whose entry is ticked "Pick up" are picked up (you run over to them) when they're within loot range. Up to 3 tries each. /mt set TrackPickup on\|off |
| `LootQbStamps` | Loot items for QB stamps I don't have | true | Corpses and chests: an item whose name matches a QB stamp you haven't got yet (MelksQB's quest list) is picked up whatever the loot profiles say - "Second Half of a Battered Sword" for SecondHalfBatteredSwordPickUp. Check chests lists it. Needs MelksQB loaded (it says which stamps are still missing). /mt set LootQbStamps on\|off |
| `LearnScrolls` | Learn scrolls I can learn | - | A spell scroll in your packs whose spell you don't know, with its school trained and your skill at least the spell's difficulty, is used to learn it - one at a time, in quiet moments (not mid-fight or while looting). Scrolls you can't learn yet are left alone. /mt set LearnScrolls on\|off |
| `CheckChests` | Check chests | false |  |
| `ChestSummary` | Check chests: say when nothing matches | false | A chest checked or looted (any of the above) with nothing the profiles want gets a line: "Dirty Old Crate scanned - No Loot Filter Matches". (Items that match always get their own line.) /mt set ChestSummary on\|off |
| `CheckCorpses` | Check corpses (looting off) | false | With Looting off (or MelkTank off): a corpse you open yourself is checked with every loot profile ticked on the Loot tab - chat says what's in it that the profiles would take; nothing is taken. (With Looting on, corpses are looted as usual.) /mt set CheckCorpses on\|off |
| `CorpseSummary` | Check corpses: say when nothing matches | false | With Looting off: a corpse you open with nothing the profiles want gets a line - "Corpse of Drudge Skulker scanned - No Loot Filter Matches" (on its own, it also has corpses you open checked). Items that match always get their own line. /mt set CorpseSummary on\|off |
| `LootOpenedCorpses` | Loot a corpse you open (Looting off) | false | With Looting off (or MelkTank off): a corpse you open yourself has what the loot profiles want taken from it. No corpse is opened or closed for you - only the one you open, while it's open. /mt set LootOpenedCorpses on\|off |
| `AutoChests` | Auto loot chests with Looting on | false | While Looting is on, chests in loot range are opened and looted for you too, with every loot profile ticked on the Loot tab. Housing storage is never touched; a chest is only looked in again once it has locked again (that is when it refills). /mt set AutoChests on\|off |
| `ChestPickLocks` | Pick locked chests | false | Auto loot chests: a locked chest gets a lockpick from the Items tab (like Nav's doors) when your Lockpick skill is at least the door margin (Nav > Doors) over its lock - up to 6 tries. Without this, a locked chest is skipped. /mt set ChestPickLocks on\|off |

## Basic - Looting

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `LootWaitOn` | After a kill, wait for the corpse before moving on | true | With Looting on, once a monster dies and nothing else is left to fight, nav waits this long for its corpse to appear and be looted before it carries on (a route, hunting an area, approaching the next monster). Fighting on is never held up. The wait ends as soon as the corpse is being looted. Single kills on a route were left behind with the loot still on them. /mt set LootWaitOn on\|off |
| `LootWaitMs` | After a kill, wait for the corpse before moving on (ms) | 1500 | /mt set LootWaitMs <number> |
| `LootWaitForInput` | Wait 3 s after I move or attack myself before looting | true | With Looting on: when your own keys move you, or you attack by hand (a key or a click, and while repeat attacks keep it going), no corpse is run to for 3 seconds after - so you can fight things yourself without being pulled off to loot. A nav's own moving doesn't count. /mt set LootWaitForInput on\|off |
| `LootUnknownSpells` | Loot spell scrolls I don't know | - | Corpses and chests: a spell scroll whose spell isn't in your spellbook is picked up whatever the loot profiles say. /mt set LootUnknownSpells on\|off |
| `LootLearnableOnly` | Only the ones I can learn now | - | Only an unknown scroll you could learn right now: its school trained, and your skill in it at least the spell's difficulty. /mt set LootLearnableOnly on\|off |
| `LootUnknownOneEach` | Only one of each unknown scroll | true | Not a second scroll of a spell you don't know: skipped when one is in your packs already, or you picked one up in the last two minutes. /mt set LootUnknownOneEach on\|off |

## Bounties

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `BountyHudOn` | Bounty pop-up | true |  |
| `BountyAutoSilas` | Use the Projection of Silas when he shows up | true |  |

## Debug

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `DumpToChat` | Send the Dump value text to chat too | false | Also writes the same lines to the chat window. /mt set DumpToChat on\|off |

## DreamWeave - Mule

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `MuleBeforeFight` | Mule out before fighting | - |  |
| `MuleHeal` | Heal the mule | - |  |
| `MuleHealPct` | Heal the mule when its health is under (%) | 60 |  |
| `MuleHealPriority` | Heal the mule before anything else (after me, the one I follow and the fellowship) | - |  |
| `MuleBuffAuto` | Buff the mule by itself | - |  |
| `MuleBuffMinutes` | Buff the mule again this many minutes after the first spell | 60 |  |
| `MuleBuffLife` | Mule buffs: Life (protections, regeneration) | - |  |
| `MuleBuffItem` | Mule buffs: Item (not the banes) | - |  |
| `MuleBuffAttr` | Mule buffs: attributes | - |  |
| `MuleBuffDefense` | Mule buffs: defenses (Invulnerability, Impregnability, Magic Resistance) | - |  |
| `MuleBuffMasteries` | Mule buffs: masteries ticked (spell ids) | - |  |

## Items - Charms

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `CharmGemAutoBuy` | Auto-buy infusion gems | false |  |

## Items - Inventory

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `InvOn` | Save each character's packs | true |  |

## Items - Organize

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `PackMerge` | Merge partial stacks | true |  |
| `PackOrgOn` | Organize automatically | false |  |
| `PackOrgPauseOnMove` | Stop organizing when I move something | true |  |
| `PackOrgPauseSec` | Stop organizing when I move something (seconds) | 30 |  |

## Items - Vendor

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `VendorAutoOnOpen` | Auto-vendor when a shop opens | false |  |
| `VendorBankChange` | Bank the change into trade notes | true |  |
| `VendorDryRun` | Dry run (report only, no trading) | false |  |
| `VendorSayBuyList` | Say in chat what's put on the buy list | true |  |
| `VendorSayBought` | Say in chat what was bought | true |  |
| `VendorSellOverKeep` | Sell anything over the Keep-up-to count | - |  |
| `VendorNeverSellSpecial` | Never sell rare, attuned, retained, tinkered or imbued items | true |  |
| `VendorIltDeposit` | Deposit pyreals with /b d after a visit (Infinite Leaftide) | true |  |
| `VendorBankPay` | Buy with the pyreals in the bank (DreamWeave) | true |  |
| `VendorPayWithNotes` | Pay with trade notes when pyreals run short | true |  |

## Loot - Profiles and options

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `LootFellowKills` | Fellows' kills too | false |  |
| `LootModeCorpses` | Finish looting first (when more than this many corpses) | 10 |  |
| `LootModeEnabled` | Finish looting first | false |  |
| `LootModeRange` | Finish looting first (range (m)) | 20 |  |
| `LootOnlyRare` | Only rares / pristine / ascendant | false |  |
| `LootOwnCorpse` | Always loot my own corpse | false |  |
| `LootRares` | Always pick up rares | true |  |
| `LootSkipMaxedPct` | Only rares / pristine / ascendant (% - skip armor / jewelry for slots already this good) | 95 |  |

## Main

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `AttackRange` | Attack range (m) | 25 | /mt set AttackRange <number> |
| `SkipBehindWalls` | Skip monsters behind walls | true | A monster with a wall, shut door or object (a table, a pillar) between you is left alone - not fired at - until the line is clear. Your pets and other creatures don't count as in the way. (ACGodot only.) /mt set SkipBehindWalls on\|off |
| `LineUpShot` | Step to where the monster can be seen | true | When every monster in range it would fire at is behind something - a pillar, a wall, an object (the sight test above), or the server says 'no line of sight' - it steps to a spot nearby that has a clear view (sideways first, then the monster's row or column, a ring round you, part of the way to it), faces it and fights on from there. At most 3 tries per monster in 30 s, each walk 6 s at most. Not round shut doors. (ACGodot only.) /mt set LineUpShot on\|off |
| `LineUpMaxM` | Step to where the monster can be seen: up to this far (m) | 8 |  |
| `PreferAttacker` | Prefer the monster attacking me | true | Among monsters of the same priority, go for the one the server says is hitting you first. Priority still comes first. (ACGodot only.) /mt set PreferAttacker on\|off |
| `CombatEnabled` | Combat | false |  |
| `LootEnabled` | Looting | false | Same switch as the Loot tab's Looting ON/OFF. /mt loot on\|off |
| `LootRange` | Loot range (m) | 20 | /mt set LootRange <number> |
| `LootFloorGap` | Skip corpses on another floor: this far above / below (m, 0 = off) | 4 | Corpses and chests this far above or below you (another floor: the game can't get you to them) are left alone until you're on their floor. 0 = never skip for height. /mt set LootFloorGap <number> |
| `NavEnabled` | Loot range (m) (Nav) | false | Return to the selected spot on the Nav tab |
| `RingLevel1` | Level 1 ring | false | /mt set RingLevel1 on\|off |
| `RingRockyShrapnel` | Rocky Shrapnel for the bludgeon ring | false | Bludgeoning: cast Rocky Shrapnel instead of the bludgeon ring (level 1 or 2), when you know it. /mt set RingRockyShrapnel on\|off |
| `RingAgony` | Ring of Agony for the void ring | false | Void: Ring of Unspeakable Agony in place of the void ring (level 1 or 2) - Tectonic Rifts I / II is cast, and the Agony Charm (held, on) fires the Agony ring for it. Needs Ring of Unspeakable Agony in your spellbook. /mt set RingAgony on\|off |
| `RingMinMonsters` | Level 1 ring (monsters) | 3 | /mt set RingMinMonsters <number> |
| `RingRadius` | Level 1 ring (m of me) | 3 | On monsters with R checked: cast a ring when at least this many monsters are this close. With fewer, cast an arc/bolt (A) or streak (S) instead. With only R checked, it always rings. /mt set RingRadius <number> |
| `LifeCostMinPct` | Costly life spells need this % of the vital (Martyr's, Heart Rend, Raven Fury) | 60 | Martyr's Hecatomb, Heart Rend and Raven Fury cost you health, Martyr's Tenacity stamina, Martyr's Blight mana. They're only cast with that vital at or above this percent; below it, the next ticked life spell (Bloodstone Bolt, a Drain) is cast instead. /mt set LifeCostMinPct <number> |
| `LifeDrainBelowPct` | Drains first below this % (Drain Health / Stamina / Mana) | 70 | A ticked Drain Health / Stamina / Mana is cast first whenever your health / stamina / mana is under this percent (it fills that vital); otherwise it is cast like the other ticked life spells. /mt set LifeDrainBelowPct <number> |
| `LifeDrainMinMobHp` | Drains first only on monsters with more health than | 200 | No drain-first on a monster with this much health or less - there's nothing to take (its health now: its most, as told or from the species, at the share last seen). If its most isn't known the drain is tried. 0: always. /mt set LifeDrainMinMobHp <number> |
| `LifeDrainSkipResisted` | Resisted once: no drain for recovery on that monster again | true | A monster that resisted a drain cast for recovery (the drain-first above) isn't drained for recovery again - the next ticked life spell is used on it instead. Only that monster; the drains still serve as plain damage. /mt set LifeDrainSkipResisted on\|off |
| `ShinySameAsBase` | Shiny / Enraged = normal monster | true | 'Shiny Banshee', 'Enraged Banshee' and 'Enraged Shiny Banshee' use the Banshee row on the Monsters tab (attacks, debuffs, weapon...) unless they have a row of their own. /mt set ShinySameAsBase on\|off |
| `NavBoost` | Nav priority boost | false | While Nav has somewhere to go, keep going - don't stop to fight or loot (healing, buffs and vitals still come first). With a route, that's the whole route. /mt set NavBoost on\|off |
| `LootBoost` | Loot priority boost | false | Loot every corpse in range that your loot rules want before fighting - even with monsters around. (Nav priority boost wins when both are on.) /mt set LootBoost on\|off |

## Main - Dispel

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `DispelCooldownS` | Auto dispel (s between uses) | 7 |  |
| `DispelOn` | Auto dispel | false |  |
| `DispelSpells` | Auto dispel: cast a dispel spell when there is no item | false |  |

## Main - Fellowship Options

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `FellowAuto` | Auto fellow management | false |  |
| `FellowCreate` | Create a fellowship when I'm not in one | false |  |
| `FellowKeywords` | Auto fellow management (tells) | xp |  |
| `FellowLandblock` | /fship landblock every | false |  |
| `FellowLandblockMin` | Add players who show up (min) | 5 |  |
| `FellowOpenOnCreate` | Open it as soon as it's created | true |  |
| `FellowRelock` | Make it again if a quest locks it | false |  |
| `FellowScan` | Add players who show up | false |  |
| `FellowScanRange` | Add players who show up (m (0 = any)) | 0 |  |
| `FmOn` | Fellow manager (answer tells as the leader) | false |  |
| `FmVoteBan` | Ban votes | true |  |
| `FmVoteKick` | Kick votes | true |  |
| `FmVoteLeader` | Leader votes | true |  |
| `FmVoteOpen` | Open votes | true |  |
| `FmWaitList` | Waiting list when full | true |  |

## Main - Pet Options

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `PetNoSummonInFight` | Summon before the fight only | false | No summons (or pet swaps) once a fight has started - Combat on with monsters in range or a cast going. The pet comes out on the way in: the summoner looks |
| `PetBeforeFight` | Pets out before fighting | false | No attack while no pet is out and one can be summoned: the essence is used at once (no waiting for a gap in casting), and the fight starts when the pet shows. The same when the pet's time runs out in the middle of a fight. It never waits long: with no essence ready, a pet that just died, or no pet within 8 s, the fight goes on. Pets are summoned from the attack range at least, so the pet range can't hold them back. /mt set PetBeforeFight on\|off |
| `PetOnlyInCombat` | Only summon while Combat is on | false | While Combat is off (or MelkTank is off), nothing is summoned - not even a pet it was about to swap in. It carries on as soon as Combat is back on. Pets already out stay out; recharging still happens. /mt set PetOnlyInCombat on\|off |
| `PetRechargeBetweenPacks` | Recharge pets between packs only | false | A pet that needs recharging waits until the fight is over (nothing in range) - even the 'after 90 s anyway' - so casting doesn't wait on it. /mt set PetRechargeBetweenPacks on\|off |

## Main - Support

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `SupHealFellow` | Heal fellowship members | false | Heals the members of your fellowship who are near you (the server tells their health, stamina and mana): the smallest level of Heal Other / Revitalize Other / Mana Boost Other that fills what's missing. /mt set SupHealFellow on\|off |
| `SupFellowPriority` | Fellow healing comes before everything but healing myself | false | Healing them comes before everything but healing yourself: attacking, looting, buffing, summoning and walking all wait. Off: it heals between fights. |
| `SupHealMules` | Their mules too (DreamWeave): heal the mules of the people Support heals | true | DreamWeave: the mules of the people healed here - the fellowship's and the followed player's - get Heal Other too, when their health is under the level below. People first, then their mules, with the same priority as their owner's. (Other players' ordinary pets can't be healed: the server turns the spell down.) /mt set SupHealMules on\|off |
| `SupHealFollow` | Heal the player I follow | false | The same switch as on the Follow nav. They're healed before the rest of the fellowship. /mt set SupHealFollow on\|off |
| `SupFollowPriority` | Follow healing comes before everything but healing myself | false | As above, for the player you follow (above the fellowship's priority). |
| `SupStam` | Also restore their stamina | false | Revitalize Other when their stamina is under the level below. |
| `SupMana` | Also restore their mana | false | Mana Boost Other when their mana is under the level below. |
| `SupHealthPct` | Heal them under this health % | 70 |  |
| `SupStamPct` | Restore stamina under this % | 40 |  |
| `SupManaPct` | Restore mana under this % | 40 |  |
| `SupFast` | Use my own health / stamina / mana (Infuse) when theirs drops fast | true | Infuse Health / Stamina / Mana gives them your own and casts much faster than Heal Other. Used when they lose the amount below within 3 seconds, and your own is above the floor. |
| `SupFastDropPct` | Dropping fast: this much of their max lost in 3 s | 15 |  |
| `SupSelfFloorPct` | Don't infuse below this % of my own | 50 |  |

## Monsters

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `MonsterLogOn` | Monster log | false | Every new monster you come across that no row of this list covers gets its own row (a copy of its family's row, else of DEFAULT), saved to the profile that's loaded. Each new name (once a session) is also written to MelkTank_MonsterNames.csv (name, species, level, landblock, where), with a full dump in MelkTank_MonsterProbe.txt. /mt set MonsterLogOn on\|off |

## Nav

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `FollowArrow` | Arrow to them | true |  |
| `FollowDist` | stay within (m) | 3 |  |
| `FollowExactPath` | Follow their exact path | false |  |
| `FollowPortals` | Follow them through portals | true |  |
| `FollowRing` | Ring under them | true |  |
| `NavChamberSpots` | Pick the spot from the chamber message | true |  |
| `NavCloseAngle` | ...and then stop and turn from (degrees) | 15 |  |
| `NavCloseDist` | Next point counts as close within (m) | 5 |  |
| `NavDoorRange` | Open doors in the way (m) | 4 |  |
| `NavDrift` | Drift allowed (m) | 1.5 |  |
| `NavLockpickMargin` | Pick locked doors (skill over lock) | -50 |  |
| `NavMaxRunM` | Don't run to a spot / point further than (m) | 1500 |  |
| `NavOpenDoors` | Open doors in the way | false |  |
| `NavPickLocks` | Pick locked doors | false |  |
| `NavPriority` | Return first (before fighting / looting) | false |  |
| `NavSmoothSteer` | Steer while running | true |  |
| `NavSteerDeadband` | Steer while running (deg off before turning) | 4 |  |
| `NavTurnAngle` | Stop and turn when the route bends this much or more (degrees) | 60 |  |

## Nav - Hunt an area

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `HuntMapShow` | Show the picked hunt area on the map even when Nav isn't hunting | - |  |
| `HuntMapLandblocks` | Show the landblock lines on the map (the area's landblock outlined) | - |  |
| `HuntPriorityFirst` | Close in on a group's highest-priority monster before fighting the nearest | true |  |
| `HuntAlertOutside` | Go after an alert monster even outside the hunt area | - |  |
| `HuntAlerts` | Alert monsters on a hunt: 0 like any other, 1 go straight to them, 2 go to them but fight on the way | - |  |
| `HuntSeekM` | Run to monsters up to (m) away (0 = only fight what comes near) | 90 |  |
| `HuntGroupM` | Monsters this close together are one group (m) | 20 |  |
| `HuntLoneM` | Lone monsters: only when this close (m) | 45 |  |
| `HuntHoldCombat` | Combat off until I'm in the middle of the group | true |  |
| `HuntFightAtM` | Start fighting within (m) | 8 |  |
| `HuntHoldRoaming` | Combat off while roaming | true |  |
| `HuntFightHp` | Fight anyway when health is under (%) | 60 |  |
| `HuntHoldMaxS` | ...or once held this long (s) | 30 |  |
| `HuntLeaveNearPlayerM` | Leave monsters with another player within (m) | 40 |  |
| `HuntPlayerM` | Roam this far from other players (m) | 80 |  |
| `HuntLegM` | Roam about this far each time (m) | 80 |  |
| `HuntLegS` | Change direction after (s) | 20 |  |
| `HuntRevisitMin` | Don't go back to a spot for (min) | 3 |  |
| `HuntGiveUpS` | Give up on monsters it can't get closer to after (s) | 15 |  |
| `HuntCrossAvoid` | Walk across avoid zones | false |  |

## Nav - Meta

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `MetaOpenLast` | Open the last meta when you log in | true |  |
| `MetaSameRestarts` | Going to the state you're already in starts it over | false |  |

## Nav - Patrol a dungeon

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `PatrolLb` | Dungeon landblock (0 = whichever I'm in) | 0 |  |
| `PatrolMinBranchM` | Go down a side branch only if it's this long (m) | 30 |  |
| `PatrolSeekM` | Run to monsters up to (m) away (0 = only fight what comes near) | 20 |  |
| `PatrolHoldCombat` | Combat off until I'm close to the monsters | true |  |
| `PatrolFightAtM` | Start fighting within (m) | 8 |  |
| `PatrolHoldWalking` | Combat off while walking the dungeon | true |  |
| `PatrolFightHp` | Fight anyway when health is under (%) | 60 |  |
| `PatrolHoldMaxS` | ...or once held this long (s) | 30 |  |
| `PatrolLeaveNearPlayerM` | Leave monsters with another player within (m) | 30 |  |
| `PatrolGiveUpS` | Give up on monsters it can't get closer to after (s) | 15 |  |
| `PatrolRestPct` | Rest while health / stamina / mana is under (%) | 0 |  |
| `PatrolEnd` | When every room has been walked (0 another lap, 1 stop) | 0 |  |
| `PatrolOpenDoors` | Open shut doors | true |  |
| `PatrolPickLocks` | Pick locked doors | false |  |
| `PatrolShowPath` | Show the patrol path on the map | true |  |
| `PatrolSameLevel` | Stay on one level (leave out the holes and shafts between levels) | true |  |
| `PatrolJumpPits` | Jump down pits when there is nothing left to walk on this level | false |  |
| `PatrolDropMaxM` | Jump down pits no deeper than (m) | 9 |  |
| `PatrolBuff` | Start the patrol with buffing on | true |  |
| `PatrolLoot` | Start the patrol with looting on | true |  |
| `PatrolSummon` | Start the patrol with summoning on | true |  |
| `PatrolCombat` | Start the patrol with combat on | true |  |
| `PatrolCorpseFirst` | After a death, go back to my corpse first | true |  |
| `PatrolTrip` | How to get to the dungeon (recall, route, portal - set on the Patrol tab) | - |  |
| `PatrolLevelsOff` | Levels left out (level numbers, comma list - set on the Patrol tab, Levels) | - |  |
| `PatrolLevelTasks` | Each level's kill task (level=flag, comma list): while one is in progress, levels whose task is done or not started are left out | - |  |
| `PatrolLineUpM` | Line up on doorways this far before them (m, 0 = off) | 3 |  |

## Nav - Restock

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `RestockOn` | Restock when supplies run low | false |  |
| `RestockOnFull` | Restock when the packs are nearly full | false |  |
| `RestockOnBurden` | Restock when overburdened | false |  |
| `RestockBurdenPct` | Overburdened means a burden at or over this % of what you can carry | 100 |  |
| `RestockFreeMin` | Nearly full means fewer than this many free pack slots | 1 |  |
| `RestockRoute` | The route that does the restocking | - |  |
| `RestockList` | What to keep, and how many (Name=Min;Name=Min) | - |  |

## Nav - Shown in the world

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `NavArrow` | Spot: arrow pointing to it | false |  |
| `NavHideUnfocused` | Hide them while the game isn't the active window | true |  |
| `NavRouteArrow` | Route: arrow to the next step | true |  |
| `NavRouteShowAll` | Route: show the whole route | true |  |
| `NavRouteShowNext` | Route: show the next step | true |  |
| `NavShowMarker` | Spot: show it in the world | true |  |

## Pets

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `MuleWithPets` | DreamWeave: call the mule when a pet is summoned | - |  |
| `MuleDismissWithPets` | DreamWeave: send the mule back when a pet is dismissed | - |  |
| `MuleAlone` | DreamWeave: keep the mule out even with no pet summoned | - |  |
| `PetLevelKill` | Pet leveling: attack a monster too once it has been fought this long | - | For leveling the pet on high-level monsters with the rows only debuffing them: a monster that's been fought this long (from your first debuff on it - the Tracking tab's time) and is still alive is attacked as well - the rows' A is treated as ticked - so it dies and the next one comes. The time is per monster. Off: the rows decide. /mt set PetLevelKill on\|off |
| `PetLevelKillMin` | Pet leveling: minutes on one monster before attacking it | 3 | Minutes on one monster before it's attacked too. /mt set PetLevelKillMin <number> |
| `DexAsheron` | Use Asheron's Lens (always catches) | false |  |
| `DexAsheronShiny` | Only on shinies | false |  |
| `DexCatch` | Catch monsters I haven't caught yet | false |  |
| `PetLogCheck` | Check /pets | true |  |
| `DexCorruption` | Corruption I on very big monsters, over | true |  |
| `DexStripProcs` | Take off cast-on-strike gear before catching | true |  |
| `DexLensFirst` | Use this lens first | true |  |
| `DexPetT11` | In T10 and up, try even if a pet is out | true |  |
| `DexCasual` | Casual catch | false |  |
| `DexRightClickCatch` | Right click (E)/(Q) on Tracking to catch | false |  |
| `DexBatPct` | Smaller bat when a crit would take more than this % of its health | 60 |  |
| `DexResonant` | Use Resonant Lens (one more try after a fail) | true |  |
| `DexResonantShiny` | Only on shinies | false |  |
| `DexResonator` | Essence Resonator on the hollows after a turn-in | true |  |
| `PetRange` | Pet range (m) | 20 |  |
| `PetUseCombatRange` | Use combat range | false |  |

## Pets - Settings

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `PetDmgCommas` | Commas in pet damage | true |  |

## Session - Bank

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `BankPoll` | Poll /bank | - |  |
| `BankPollMin` | Minutes between /bank polls | 10 |  |

## Settings - Advanced - Ghost monsters

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `GhostCheck` | Skip monsters that aren't really there | true | Off: never skip a monster for this (it's swung at until it dies or something else takes over). /mt set GhostCheck on\|off |
| `GhostSeconds` | A ghost after this long with no sign (s) | 12 | How long melee / missile attacks can go on without one of your hits landing, the monster evading, or (below) its health going down, before it's taken for a ghost. Raise it for very tough monsters. /mt set GhostSeconds <seconds> (3 - 300, default 12) |
| `GhostSkipSeconds` | Leave a ghost alone for (s) | 120 | After that it's a target again (if it's still shown). /mt set GhostSkipSeconds <seconds> (5 - 3600, default 120) |
| `GhostHealthCounts` | Its health going down counts as a sign | true | The health bar of the selected monster dropping keeps it from being called a ghost, even when the hit lines aren't recognised. /mt set GhostHealthCounts on\|off |

## Settings - Advanced - Mag-Tools replacement

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `MtCommands` | Do Mag-Tools' /mt commands from metas and routes | true | /mt use / give / select / jump / face / combatstate / fellow are done as the matching /ub command, /mt drop drops from the pack, /mt click yes\|no answers the yes/no pop-up - so metas don't need Mag-Tools. Others (/mt send ...) are passed on as typed. /mt set MtCommands on\|off |

## Settings - Advanced - Server

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `LifeDamage` | DreamWeave: Life as a damage type (pickers, loot, ID text, compare) | false |  |

## Settings - Advanced - VTank replacement

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `VtCommands` | Run /vt commands from metas and routes | true | While a meta runs, /vt lines it or a route sends (mexec, addnavpt, opendoors ...) are done by MelkTank instead of going to VTank. /mt set VtCommands on\|off |
| `VtLiveUb` | Use the running UtilityBelt when it's loaded more than once | true | Meta expressions (getvar, setvar ...) go to the UtilityBelt copy that has them set up - an old copy left from a failed start doesn't, and conditions then never come true. /mt set VtLiveUb on\|off |
| `VtStandIn` | Give UtilityBelt VTank's library (uTank2) | true | UtilityBelt asks for VTank's library every time it writes to chat. With VTank off it can't find it and fills exceptions.txt and chat with errors; this hands it VTank's file (only loaded - VTank itself doesn't start). UB asks as it starts: a change applies from the next login. /mt set VtStandIn on\|off |
| `VtStandInVirindi` | Give UtilityBelt the other Virindi libraries (VirindiHUDs, Views, Chat) | true | With VTank off nothing loads VirindiHUDs (and friends) for UtilityBelt, so UB stops part way through starting: no /ub commands, no getvar / setvar for metas, and a UB icon for every try. This hands it the files from the VirindiPlugins folder. A change applies from the next login. /mt set VtStandInVirindi on\|off |
| `VtUbLootWatch` | Stop UtilityBelt waiting for VTank's loot profile | true | UB's inventory tool asks VTank for its loot profile on every radar update until it gets one - with VTank off that throws each time (red "RadarUpdate threw an error ... InventoryManager" lines). This takes that check off. /mt set VtUbLootWatch on\|off |

## Settings - Areas

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `AreaLoadLoot` | Switch profiles by area (load its loot profiles) | true |  |
| `AreaLoadNav` | Switch profiles by area (load its Nav (spot or route)) | true |  |
| `AreasEnabled` | Switch profiles by area | false |  |
| `AreasOnArrival` | Only when I arrive (portal or login) | true |  |
| `BountyLumRate` | T11+: lum/hr from the bounty reward | false |  |
| `CountLumTokens` | Count lum tokens as luminance earned | true | Thaelaryn Tokens of Luminance (the T11 and Banshee bounty rewards) count toward the Session's luminance earned and lum / hr when they land in your packs - whether you deposit them or not. /mt set CountLumTokens on\|off |
| `AutoUseAttackGems` | Use "Gem of" attack augmentation gems after looting | - | Gem of War / Void / Melee / Missile / Creature / Item / Life Augmentation (hunting drops in T11+, +1 each): used as they land in your packs, once the corpse is looted and you're not busy - one every 2 seconds. A gem that won't use (an old one) is left alone. /mt set AutoUseAttackGems on\|off |
| `LumTokenB` | B each | 50 | /mt set LumTokenB <number> |

## Settings - Chat

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `TellKeep` | Keep them between sessions | false | /mt set TellKeep on\|off |
| `TellLog` | Log tells | true | /mt set TellLog on\|off |

## Settings - Debuffs / DoTs

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `DebuffAllFirst` | Debuff all nearby monsters first | true | On: vuln/DoT every monster in range (highest priority first, then closest) before attacking. Off: debuff only the current target, then attack it. /mt set DebuffAllFirst on\|off |
| `FractureAll` | Nether Fracture on every monster | false | On: every monster is treated as if its NF column were ticked - primed and released with Nether Streak - without going through the monster list. Off: only the rows with NF ticked. /mt set FractureAll on\|off |
| `FractureDelayS` | Nether Streak delay after priming (s) | 8 | /mt set FractureDelayS <number> |
| `FractureMin` | Only prime when at least (monsters within 5 m of it) | 2 | /mt set FractureMin <number> |
| `FractureMinOn` | Only prime when at least | true | /mt set FractureMinOn on\|off |
| `FractureReprime` | Prime again after each release | false | On: after its Nether Streak the three DoTs are cast again and it's released again after the delay - for monsters that live long. Off: one release per monster, then it's attacked as usual. /mt set FractureReprime on\|off |
| `PrimeEveryNF` | Prime every NF monster yourself - higher priority first, then the furthest from it | false | Every NF monster gets Corruption, Destructive Curse and Corrosion cast on it by hand (copies from the void spread don't count - they don't prime it), so each one is primed and released. Order: the highest priority first, then the ones furthest from it (from the first one primed, if they're all the same priority), then the closer ones. The 'at least N within 5 m' check still applies. /mt set PrimeEveryNF on\|off |
| `PrimeFocus` | Prime the focused monster | false | For the Infinite Leaftide nether DoT build only (Corruption, Destructive Curse, Corrosion, Nether Streak) - it is not a way to stick to one monster. The monster you focus (Focus selected) always gets Corruption, Destructive Curse and Corrosion cast on it by hand - even if it has them from the void spread - so it's primed, then released with Nether Streak after the delay. Its NF column doesn't need to be ticked, and the 'at least N monsters within 5 m' check doesn't apply. /mt set PrimeFocus on\|off |
| `PrimeHigh` | Always prime monsters with priority at least | false | /mt set PrimeHigh on\|off |
| `PrimeHighMin` | Always prime monsters with priority at least | 2 | /mt set PrimeHighMin <number> |
| `PrimeOnePerWand` | One prime per wand (mixed packs) | true | Monsters that use the same wand (its slayer is for them) get one of them primed and released - the big one (forced / highest priority), else the nearest - instead of each one. Then the next wand's monsters the same way, then streaks (wand in hand first), swapping back for any left. Forced ones (focus, priority at least N) are still primed. /mt set PrimeOnePerWand on\|off |
| `RePrimeFresh` | New prime if the pack is barely touched | true | When a wand's primed monster dies, the rest of its pack is checked (identified for their health): if one is still above 95%, the nearest one above 90% becomes a new prime - its DoTs are cast again from scratch (whatever MelkTank thought the spread put on it). Both values are on the Tuning tab (Casting). /mt set RePrimeFresh on\|off |
| `RefreshDots` | Refresh DoTs | true | /mt set RefreshDots on\|off |
| `RefreshLeadSeconds` | Reapply seconds before it ends | 5 | /mt set RefreshLeadSeconds <number> |
| `RefreshVulns` | Refresh vulns | true | /mt set RefreshVulns on\|off |
| `SkipVulnsOn` | Skip vulns already on it (pet, mule, others) | true | The server tells which vulns are on each monster, whoever cast them. (For vulns only: void DoTs that Nether Bloom spreads are left alone by themselves.) With this on, a vuln (or Imperil, Yield...) isn't cast while the monster has the same one at your level or higher. A weaker one is still cast over, and with 'Refresh vulns' on it's cast when the one on it is about to run out. DreamWeave only. DoTs are always your own. /mt set SkipVulnsOn on\|off |
| `StreakDotted` | ... and anything with all three void DoTs (from the spread) | false | Also streak monsters that have Corruption, Destructive Curse and Corrosion but were never primed - the ones that got them from the void spread (with 'Trust the void spread' on, they aren't cast on, so they're never primed). /mt set StreakDotted on\|off |
| `StreakPrimed` | Nether Streak anything primed, until it's dead | false | Like ticking S on its row, for every monster the game has said is primed (it was cast on by hand), even after its prime is used up: once there's nothing else to cast (debuffs up), it's attacked with Nether Streak until it dies. Not while its Nether Fracture delay is running (a Streak releases the burst - too early and it's a small one). /mt set StreakPrimed on\|off |
| `TrustSpread` | Trust the void spread within | false | /mt set TrustSpread on\|off |
| `TrustSpreadM` | Trust the void spread within (m) | 10 | /mt set TrustSpreadM <number> |
| `TrustSpreadMax` | Trust the void spread within (nearest at most) | 2 | /mt set TrustSpreadMax <number> |
| `UseDotLines` | Use the DoT damage lines | true | Needs the game's DoT lines on (/ilt dotlines 1-10): each DoT on each monster reports its damage every few seconds. On: a DoT whose lines stop coming has ended - it's cast again then, not when its timer guessed. With 'Trust the void spread' on, a DoT seen ticking on a monster you didn't cast it on (the spread) counts as on while it ticks. Lines naming a monster that has others of the same name around are only used when it's clear which one. /mt set UseDotLines on\|off |

## Settings - Debug

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `MaxHpLog` | Log max health changes | true | A MAXHP line in the debug log whenever the game's max health (or the max MelkTank uses) changes, with health at that moment and the spells that came on or went off since the last line. /mt set MaxHpLog on\|off |

## Settings - Debug - Timing - where MelkTank's time goes

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `DebugLog` | Debug log | true | Writes every cast, every 'You cast' line and every status change to MelkTank_debug_[character].txt in Logs\[character] (one per character; the older half is dropped past the Tuning size cap), with millisecond times. /mt set DebugLog on\|off |
| `PerfLog` | Perf log | true | Every minute: this table is written to Logs\<character>\MelkTank_Perf_<character>.txt (the latest only) and one line (time, total, fps, the top parts) is added to MelkTank_PerfLog_<character>.txt - how it went over a session. Off: nothing is written (/mtank perf still writes the table once). /mt set PerfLog on\|off |

## Settings - Default Attacks

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `AttackPower` | Melee/missile power % | 100 | Melee power / missile accuracy for weapon attacks (like the power bar). Attacks are sent directly - no keys are pressed. Turn on auto-repeat attacks in AC's options. /mt set AttackPower <number> |
| `AutoElementBySpecies` | Auto damage: use what the species is weakest to | true | /mt set AutoElementBySpecies on\|off |
| `AutoSwitchMeleeMissile` | Auto damage: switching melee <-> bow for it | true | With a melee or missile default attack and <AUTO> weapons: when a bow you carry does an element the monster is weaker to than any melee weapon you carry (or the other way round), it's used - a monster immune to your sword's fire gets your lightning bow. Only where the monster's Attack (Monsters tab) allows that kind. Off: only weapons of your default attack's kind. /mt set AutoSwitchMeleeMissile on\|off |
| `DefaultShield` | Shield with one-handed melee weapons | - | For monsters whose Off hand is <AUTO>: while fighting with a one-handed melee weapon, the shield on your Items list is put on. Not with a wand, a bow or a two-handed weapon. A row's own Off hand (a shield by name, <AUTO SHIELD>, <NONE>...) still wins. /mt set DefaultShield on\|off |
| `CloseTurnLeast` | When surrounded, turn the least | true | Monsters this close are taken in order of how little you have to turn - the one beside or behind your last target next - instead of strictly the nearest. Priority still comes first. /mt set CloseTurnLeast on\|off |
| `CloseTurnRange` | When surrounded, turn the least (within m) | 4 | /mt set CloseTurnRange <number> |
| `ConfirmSwaps` | Go on when the swap is done | true | Weapon swaps and combat mode changes: carry on as soon as the game shows them done (the wand in your hands, the new mode) instead of waiting out the full Equip / Mode timers. Shortest waits and the extra settle time are on the Tuning tab (Swap: ...). Off: the full timers, as before. /mt set ConfirmSwaps on\|off |
| `FewerWeaponSwaps` | Swap weapons as little as possible | true | Monsters whose row uses the weapon you're holding are attacked first - ahead of Priority - so it's only swapped when none of them are left. Vulns are cast with whatever wand is in hand (a slayer doesn't change them); DoTs use the row's wand (the slayer counts), and everything the wand in hand can do goes first. A focused monster and the weapon test still go first. /mt set FewerWeaponSwaps on\|off |
| `HoldVTankNav` | Stop VTank navigation while in combat | true | Holds VTank's navigation while monsters are in range, or while any monster you've DoT'd is still alive. VTank resumes its route a moment after the last one dies. /mt set HoldVTankNav on\|off |
| `PeaceIdleS` | Peace mode when idle after (s) | 10 | /mt set PeaceIdleS <number> |
| `PeaceOnlyNav` | Peace mode only with Nav on | false | Both peace mode settings only do anything while Nav is on. With Nav off you stay in the stance you're in. /mt set PeaceOnlyNav on\|off |
| `PeaceRightAway` | Peace mode right away | false | With Combat on: peace mode the moment the last monster in attack range dies - before looting, no wait. The weapon / wand stays equipped (only the stance changes). Waits only for a cast still in the air, buffing, healing, salvaging or aetheria. Works without the box on the left. /mt set PeaceRightAway on\|off |
| `PeaceWhenIdle` | Peace mode when idle after | false | Nothing in attack range, no corpses waiting and nothing being cast or buffed for this long: put weapons / wand away (peace mode). Running is faster and nothing drains while you travel. Combat picks the right mode again as soon as there's something to fight. /mt set PeaceWhenIdle on\|off |
| `PreEquipOnApproach` | Equip the next pack's wand on the way | true | Following a route: when monsters come within the Tuning tab's "Equip on the way" distance (40 m), the wand most of them need (their slayer) goes in hand while you're still walking, so the fight starts with the first cast. /mt set PreEquipOnApproach on\|off |
| `TimerOnPetHit` | Start the Tracking timer on my pet's hits too | false | The Time column on the Tracking tab starts at your first debuff or attack on a monster. Ticked: your pet's first hit on it starts it too ("[Pet] ... hit <monster> for ..."). /mt set TimerOnPetHit on\|off |
| `TimerOnSpread` | Start the Tracking timer when the void spread reaches it | false | 'Your void magic spreads to N more creatures': the monsters around the one cast on (within the spread's reach - the 'Trust the void spread within' metres, else 10 m) start their Tracking timer then, as if you'd hit them. /mt set TimerOnSpread on\|off |

## Settings - Healing Options

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `TopOffHealthOn` | Top off health | false |  |
| `TopOffStaminaOn` | Top off stamina | false |  |
| `TopOffManaOn` | Top off mana | false |  |
| `EmergencyHeal` | Emergency heal (Stamina to Health spam in magic mode) | false | Already in magic mode and health under the % set: Stamina to Health Self (the level set) is sent over and over, ahead of any healing kit, ignoring the wait after the last cast and any misses - it just keeps pushing it until health is back over the %. Nothing else (combat, buffing, looting) goes on while it does. Not in melee or missile mode. /mt set EmergencyHeal on\|off |
| `EmergencyHealPct` | Emergency heal under this health % | 40 | Under this health % the emergency heal takes over from everything else (see the checkbox's hover text). Higher = it steps in earlier. /mt set EmergencyHealPct <number> |
| `EmergencyHealLevel` | Emergency heal: Stamina to Health level | 3 | The Stamina to Health Self of this level (8 = the Incantation). One you don't know: the nearest known below it, else the lowest above. /mt set EmergencyHealLevel <1-8> |
| `DeathStopBuff` | Buffing | true | When you die, buffing is switched off (and stays off until you turn it back on). /mt set DeathStopBuff on\|off |
| `DeathStopCombat` | Combat | true | When you die, combat is switched off (and stays off until you turn it back on). /mt set DeathStopCombat on\|off |
| `DeathStopLoot` | Looting | true | When you die, looting is switched off (and stays off until you turn it back on). /mt set DeathStopLoot on\|off |
| `DeathStopPet` | Summoning | true | When you die, summoning is switched off (and stays off until you turn it back on). /mt set DeathStopPet on\|off |
| `DeathStopNav` | Nav | false | When you die, nav is switched off (and stays off until you turn it back on). /mt set DeathStopNav on\|off |
| `DeathStopMeta` | Meta | false | When you die, a running meta is stopped (start it again from Nav > Meta). Off by default: a meta can have its own death rules. /mt set DeathStopMeta on\|off |
| `HealEnabled` | Heal with kit below | false | /mt set HealEnabled on\|off |
| `HealPercent` | Heal with kit below (%) | 60 | A heal starts when health falls under this %: HIGHER = heals earlier and more often (uses more kit, stamina or mana and takes time from attacking), LOWER = later. If heals come late or the character dies, raise it. /mt set HealPercent <number> |

## Settings - Item Hover

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `HoverColors` | Compare colours | true | Colour the compare line like chat: green better, light green better overall (some lower), light red worse overall (some higher), red worse. /mt set HoverColors on\|off |
| `HoverCompare` | Compare | true | The line comparing it with what you have on (or your Compare weapon / listed shield). /mt set HoverCompare on\|off |
| `HoverDetails` | Details | true | The ItemInfo summary: spells, wield, craft, value, burden, mods / details. /mt set HoverDetails on\|off |
| `HoverInfoAskId` | Item panel when I hover an item (ask for its ID) | true | An item that hasn't been identified yet is appraised when you hover it, so the panel can fill in. /mt set HoverInfoAskId on\|off |
| `HoverInfoOn` | Item panel when I hover an item | true | Hover an item in your packs, on your paper doll or in an open corpse / chest: a panel beside the mouse shows the loot rule that takes it (and its profile), its ItemInfo summary and how it compares with what you have on. /mt set HoverInfoOn on\|off |
| `HoverLootRule` | Loot rule | true | Which loot profile and rule takes it, and what it does (keep, salvage...). /mt set HoverLootRule on\|off |
| `HoverScore` | Score | true | The numbers the loot rules use: armor / jewelry - the four mods as a % of the max, yours, and the difference; casters - the damage gain overall and on the best slayer. /mt set HoverScore on\|off |

## Settings - Items

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `AutoChunkAetheria` | Chunk aetheria (Chunk rules) | true | When nothing is in attack range and every corpse is looted: each untuned Coalesced Aetheria whose first matching loot rule has the Chunk action gets your Lugian Aetheria Hammer used on it (peace mode first) - it becomes chunks. /mt set AutoChunkAetheria on\|off |
| `AutoSalvage` | Salvage what the loot profile marks Salvage | false | Items looted by a rule with the Salvage action are salvaged when nothing is in attack range and no corpses are waiting: the ust is opened, they go in, it's salvaged and the window closed. Needs a ust in your pack. /mt set AutoSalvage on\|off |
| `AutoStack` | Stack items | false | While on, everything that can stack is stacked, wherever it is. Main pack items go onto their stack in a side pack first, or else onto another stack in the main pack; stacks in side packs are merged with each other (smaller onto bigger). A full stack is skipped for another with room; with none it stays put. /mt set AutoStack on\|off |
| `AutoYes100` | Answer Yes to 100% pop-ups (tinkering) | true | Like Mag-Tools' Auto Click Yes on 100%: a yes/no pop-up that says 100% (tinkering's "100% chance ... continue?") is answered Yes before it shows. Anything less than 100% still asks you. /mt set AutoYes100 on\|off |
| `ChunkForce` | Chunk even in a fight when more than | false | For low level spots that never go quiet: once more than this many items are waiting for the hammer, chunk them anyway, between casts / attacks (MelkTank goes to peace mode for each one, then back). /mt set ChunkForce on\|off |
| `ChunkForceCount` | Chunk even in a fight when more than (waiting) | 10 |  |
| `ChunkWeapons` | Chunk corrupted weapons (Chunk rules) | true | The same for weapons a Chunk rule catches - only ones without an imbue (corrupted weapons; T11+ loot always has one). They become powder. /mt set ChunkWeapons on\|off |
| `IdAnnounce` | Chat line for items I identify | true | When you appraise an item, its stats go to chat: ItemInfo: <matching rule> - <name>, <spells>, Wield ..., Craft, Value, BU, Mods [...] The item name shows as a green item link. /mt set IdAnnounce on\|off |
| `IdMobs` | ... and for monsters | false | Identify a monster: Brown Rabbit - Level 4 - 5/5 Health D: 10 DR: 5 - No Essence Caught - No QB (D / DR only when it has them; Essence Caught / QB for Catch from the Dex). /mt set IdMobs on\|off |
| `IdPlayers` | ... and for players | false | Identify a player: Name - Level 275 - Enl 3 - D: 20 CD: 15 DR: 30 /mt set IdPlayers on\|off |
| `IdCompare` | Compare to my weapon | true | When you identify a weapon like the one you're wielding (same element for casters and bows, same weapon type for melee), add a line comparing them. Colour: green better, yellow mixed, red worse - from wands: % vs. Monsters and Void Rend; bows: Damage Mod, Elemental Damage and rend; melee: damage and rend. Armor / jewelry / clothing: Damage Resist, Damage Rating, Crit Damage Rating and All Attributes as a % of the max (69) against the piece you wear there (rings / bracelets: the weaker of the two), and their total. /mt set IdCompare on\|off |
| `CompareKeepSpecial` | Keep special pieces | true | A piece you wear with a slot special (Regeneration bracers, Fortify Vitals helm, Pct HP Damage gauntlets, Battle Mending chest, Cheat Death boots) is only compared against an item that has the same special and fits there - anything else is compared with your other places it can go (or says it would replace a special piece). /mt set CompareKeepSpecial on\|off |
| `LootAnnounce` | Chat line for each looted item | true | /mt set LootAnnounce on\|off |
| `LootMainWeapon` | Main weapon back in hand before looting | true | When the fight is over (nothing left to cast at - DoTs can still be ticking) and corpses are waiting, swap from a monster row's weapon (a slayer, say) back to the Default row's weapon before opening the first corpse, so loot is compared - and "vs Equipped" loot rules judged - against your main weapon. Only swaps like for like (wand for wand ...). The next fight wields the row's weapon again. Not needed (and skipped) when a weapon is ticked "Compare" on the Items tab. /mt set LootMainWeapon on\|off |
| `ManaTopUp` | Top up gear mana below | false | Your worn and wielded items are appraised every 30 s. When any has less mana than this %, a mana stone (the ones on Items > Other Items first, top to bottom, then any infinite one) is used on you, which fills everything you have equipped. /mt set ManaTopUp on\|off |
| `ManaTopUpPercent` | Top up gear mana below (%) | 20 | /mt set ManaTopUpPercent <number> |
| `ManaSiphon` | Loot items with mana and drain them into empty mana stones | false | Gear (weapons, armor, jewelry, wands) that no loot rule wants but that holds more than this much mana is looted (corpse items are appraised to see their mana), and an EMPTY mana stone is used on it: the stone drains the mana out and the item is destroyed. The charged stone is then used on you when your gear's mana runs low (top up, above). Keeps the stones full when it can. Nothing a loot rule keeps, nothing worn, nothing on the Items tab is drained. Keep your mana stones with a loot rule (Keep 5). /mt set ManaSiphon on\|off |
| `ManaSiphonMin` | Loot items with mana and drain them (more than this much mana) | 1000 | Current mana in the item, at least. /mt set ManaSiphonMin <number> |
| `RevealAetheria` | Reveal aetheria (Reveal rules) | true | The same for the Reveal action: an Aetheria Mana Stone is used on it (revealing its colour and surge). Off: Reveal rules still loot them, they just aren't revealed. /mt set RevealAetheria on\|off |
| `SalvagePartialBags` | Salvage what the loot profile marks Salvage (with partial bags) | true | Also put in salvage bags with less than 100 units of the same material (or two or more partial bags of one material), so they combine. /mt set SalvagePartialBags on\|off |

## Settings - Memory

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `AutoRelogGB` | Relog before memory runs out (GB) | 1.5 | /mt set AutoRelogGB <number> |
| `AutoRelogOn` | Relog before memory runs out | true | The game client's memory climbs as items are seen (a known AC leak) and it hangs at about 1.6-1.7 GB. On: past this size, at the next calm moment (nothing in range, nothing to loot - or after 20 minutes regardless), MelkTank exits the game cleanly and the PC service (MelkTank Remote) starts it again. Only when this game was started by the MelkTank launcher - otherwise (Windows, ThwargLauncher) nothing would start it again, so it doesn't relog (it says so in chat once). /mt set AutoRelogOn on\|off |
| `AutoRelogWaitMin` | Relog anyway after this many minutes without a calm moment | 20 | /mt set AutoRelogWaitMin <number> |
| `MemLog` | Log where the memory goes (once a minute) | true | Logs\<character>\MelkTank_MemLog_<character>.csv, a line a minute: private memory, the .NET heap (every .NET plugin together), the rest (the game client itself and Decal's native parts), builds loaded by hot reloads, objects the client knows, inventory and kills - to see which part climbs. Takes effect straight away. /mt set MemLog on\|off |

## Settings - Mini control window

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `MiniShow` | Show the mini control window | true | The small window with the Master / Combat / Nav / Loot ... switches. Also: /mtank mini [on\|off\|reset], or its icon on UtilityBelt's bar. /mt set MiniShow on\|off |

## Settings - Spell Duration

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `CalibBaseMinutes` | Known buff base (min) | 90 | /mt set CalibBaseMinutes <number> |
| `CalibObservedMinutes` | Same buff in game (min) | 9270 | Cast a buff whose base you know (level 8 creature = 90 min), read its duration in game, and enter both. The multiplier is applied to every vuln and DoT. /mt set CalibObservedMinutes <number> |
| `DebuffMultiplier` | Vuln/DoT duration multiplier | 103 | /mt set DebuffMultiplier <number> |
| `DurationAugs` | Duration augs | 2000 | /mt set DurationAugs <number> |

## Settings - Spell Options

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `Level1Drain` | Level 1 drain | false | Drain Health / Stamina / Mana Other at level 1 (the fast cast) instead of level 8 - for the drains on the Monsters tab and for 'Top off' with Drain. If the chosen level isn't in your spellbook, the nearest known level is used. /mt set Level1Drain on\|off |
| `CastRecoveryMs` | Cast recovery (ms) | 1000 | How long to wait after a cast before the next one is sent, in milliseconds. Lower = faster casting but more casts sent while the game is still busy (they fail or are ignored); higher = slower. With 'Cast as soon as the game is done' on, this becomes the longest wait. /mt set CastRecoveryMs <number> |
| `CastEarly` | Cast as soon as the game is done | false | ACGodot: the next cast goes once the game says the last one is over (Advanced > Casting: 'Next cast once the game is done') instead of waiting out the whole recovery above - which becomes the longest wait. Nothing is sent while the game says a cast is still going either way. /mt set CastEarly on\|off |
| `Level1Dot` | Level 1 DoT | false | Casts damage-over-time spells at level 1 (the fast cast) instead of the highest level you know: quicker and easier to land, but weaker. /mt set Level1Dot on\|off |
| `Level1Void` | Level 1 void | false | If the chosen level isn't in your spellbook, the nearest known level is used. /mt set Level1Void on\|off |
| `Level1Vuln` | Level 1 vuln | false | Casts the vulnerability spell at level 1 (the fast cast) instead of the highest level you know. Vulnerabilities and imperils raise the damage whatever hits the monster does (pets and melee build included); whether they help a given build's own spells depends on the server and the build. /mt set Level1Vuln on\|off |
| `Level1War` | Level 1 war | false | /mt set Level1War on\|off |
| `UseBolts` | Bolts instead of arcs | false | Unticked: the A column casts arcs. Ticked: it casts bolts. /mt set UseBolts on\|off |

## Settings - Support

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `PlayerBuffAuto` | Buff the chosen player by themselves | - |  |
| `PlayerBuffTarget` | The player buffed by themselves | - |  |
| `PlayerBuffMinutes` | Buff players again this many minutes after the first spell | 60 |  |
| `PlayerBuffMasteries` | Player buffs: masteries, crafting and other skills ticked (spell ids) | - |  |

## Tracking - Settings

| Setting (`/mt set`) | What it is | Default | More |
|---|---|---|---|
| `TrackMaxRange` | Max range | false | Which other monsters Main lists, combat on or off - unticked: those within your attack range; ticked: every monster the game shows you (the attack range used for fighting isn't changed). Always at any distance, whatever this says: monsters with ALT ticked on the Monsters tab and anything on Tracking > List - they show up as soon as the game client knows about them. /mt set TrackMaxRange on\|off |
