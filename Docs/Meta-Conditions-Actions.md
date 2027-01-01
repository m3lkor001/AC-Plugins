# MelkTank metas: conditions and actions

Generated from MelkTank b1217. A meta is a set of *states*; each state has *rules* (a condition and an action). Rules are checked top to bottom every tick, and the first whose condition is true runs its action.

Types: `s` text, `i` whole number, `d` decimal, `hex` hex number, `ba` bytes (embedded data), `kids` = child conditions/actions listed under it. `kv` = it has named fields, listed below it. The numbers are the ids saved in `.met` files.

## Conditions

### Never  (id 0)

Never true - the rule is switched off.

### Always  (id 1)

Always true.

### All of  (id 2)

True when every condition under it is true.

Takes child conditions.

### Any of  (id 3)

True when at least one condition under it is true.

Takes child conditions.

### Chat line matches  (id 4)

A chat line matched this (regular expression) since the state started.

### Main pack free slots <=  (id 5)

Free slots in your main pack are at most this many.

### Seconds in this state >=  (id 6)

You've been in this state at least this many seconds.

### Route finished / empty  (id 7)

The nav route has nothing left to do.

### You died  (id 8)

You died (since the state started).

### A vendor is open  (id 9)

Any vendor window is open.

### The vendor closed  (id 10)

A vendor window closed.

### Item count <=  (id 11)

You carry at most this many of an item.

Fields: `n=item (s)`; `c=count (i)`

### Item count >=  (id 12)

You carry at least this many of an item.

Fields: `n=item (s)`; `c=count (i)`

### Monsters named ... within  (id 13)

At least this many monsters with the name (regex) within the distance.

Fields: `n=name (s)`; `c=count (i)`; `r=distance (d)`

### Monsters of priority ... within  (id 14)

At least this many monsters of this priority within the distance.

Fields: `p=priority (i)`; `c=count (i)`; `r=distance (d)`

### Need to buff  (id 15)

Buffs need doing.

### No monsters within  (id 16)

No monsters within the distance.

Fields: `r=distance (d)`

### Landblock is  (id 17)

You're in this landblock.

### Landcell is  (id 18)

You're in this landcell.

### Entered portal space  (id 19)

You went into portal space (since the state started).

### Left portal space  (id 20)

You came out of portal space (since the state started).

### Not  (id 21)

True when the condition under it is false.

Takes child conditions.

### Seconds in state (persistent) >=  (id 22)

Like seconds in this state, but it keeps counting through calls to other states.

### Time left on spell >=  (id 23)

A spell on you has at least this long left.

Fields: `sid=spell id (i)`; `sec=seconds (i)`

### Burden % >=  (id 24)

Your burden is at least this %.

### Distance to any route point >=  (id 25)

You're at least this far (metres) from every point of the route.

Fields: `dist=distance (d)`

### Expression  (id 26)

A meta expression is true.

Fields: `e=expression (s)`

### Client dialog popup  (id 27)

A dialog popped up.

Fields: `p=text (s)`

### Chat capture  (id 28)

A chat line matched (regex with named groups) - the groups become variables.

Fields: `p=pattern (s)`; `c=colours (s)`

### Bluetooth device connected  (id 29)

A paired Bluetooth device whose name contains this text (not case sensitive - blank: any paired device) is connected right now. Checked every few seconds, not every frame.

Fields: `n=name (s)`

### Someone's nearby  (id 30)

Another player (not you, and not one of your own other characters, listed by name) is within the distance (metres - blank: 40).

Fields: `r=distance (d)`; `x=your other characters (s)`

### Phone trigger 1  (id 31)

Set from your phone (an iPhone Shortcut, a smartwatch, Home Assistant...) by hitting the phone service's /api/command with action "setopt", feature "phonetrig1" and value "on" (or "off" to clear it) - stays as it's set until something changes it (that, or a "Set MT option" action here with option phonetrig1).

### Phone trigger 2  (id 32)

Like Phone trigger 1, but its own flag (feature "phonetrig2").

### Phone trigger 3  (id 33)

Like Phone trigger 1, but its own flag (feature "phonetrig3").

### Phone trigger 4  (id 34)

Like Phone trigger 1, but its own flag (feature "phonetrig4").

### Phone trigger 5  (id 35)

Like Phone trigger 1, but its own flag (feature "phonetrig5").

### Vendor visit finished  (id 100)

A vendor visit (Items > Vendor) finished since the state started, with this result: success, partial, failed or any.

Fields: `r=result (s)`

## Actions

### Nothing  (id 0)

Does nothing.

### Go to state  (id 1)

Switches to another state.

### Chat command  (id 2)

Sends a chat command (/vt ..., /ub ..., /mt ...).

### Do all of  (id 3)

Does every action under it, in order.

Takes child actions.

### Load embedded route  (id 4)

Loads the nav route stored in the meta.

### Call state  (id 5)

Goes to a state; a 'Return from call' comes back to the return state.

Fields: `st=state (s)`; `ret=return to (s)`

### Return from call  (id 6)

Goes back to where the last call came from - another state here, or (from a 'Call meta') the meta that called this one, at its return state, or reset to its default if that's blank.

### Call meta  (id 16)

Switches to another meta file by name and runs it (at the state given, or its default start); a 'Return from call' there comes back here - at the return state, or reset to this meta's default if that's blank.

Fields: `mt=meta (s)`; `st=start state (s)`; `ret=return to (s)`

### Expression  (id 7)

Runs a meta expression.

Fields: `e=expression (s)`

### Chat expression  (id 8)

Sends the result of an expression as a chat command.

Fields: `e=expression (s)`

### Set watchdog  (id 9)

If you don't move this far in this time, go to the state.

Fields: `s=state (s)`; `r=distance (d)`; `t=seconds (d)`

### Clear watchdog  (id 10)

Turns the watchdog off.

### Get MT option  (id 11)

Puts one of MelkTank's switches (combat, looting, buffing...) into a variable (1 on, 0 off).

Fields: `o=option (s)`; `v=variable (s)`

### Set MT option  (id 12)

Turns one of MelkTank's switches (combat, looting, buffing...) on or off.

Fields: `o=option (s)`; `v=value (s)`

### Create view  (id 13)

Makes a meta view (a window of buttons) from XML.

Fields: `n=name (s)`; `x=xml (ba)`

### Destroy view  (id 14)

Closes a meta view.

Fields: `n=name (s)`

### Destroy all views  (id 15)

Closes every meta view.

### Alert on phone  (id 17)

Sends a short note to your phone (it shows up as a notification within about 10 s), the same way Claude leaves you a note on the PC - needs the phone service (MelkTankRemote) running on this PC.

Fields: `m=message (s)`

### Use item  (id 100)

Uses an item in your pack by name.

Fields: `n=item (s)`

### Talk to NPC  (id 101)

Uses (talks to) the nearest NPC with this name.

Fields: `n=NPC (s)`

### Use portal  (id 102)

Uses the nearest portal with this name.

Fields: `n=portal (s)`

### Give item to NPC  (id 103)

Gives an item from your pack to the nearest NPC with this name.

Fields: `i=item (s)`; `n=NPC (s)`

### Load route  (id 104)

Loads one of your routes (Nav > Routes) by name - not embedded, so editing the route changes what the meta runs.

Fields: `n=route (s)`

### Hunt an area  (id 106)

Picks one of your hunt areas (Nav > Routes > Hunt an area), switches Nav to hunting it and turns Nav on. It needs to be near (the area waits otherwise) - get there with a route first; the expression huntdistance[`name`] says how far it is.

Fields: `n=hunt area (s)`

### Patrol a dungeon  (id 107)

Starts a saved patrol (Nav > Patrol a dungeon > Saved patrols): its settings put in place, Nav switched to Patrol and turned on. It patrols the dungeon you're in (or the one it's set for), so get there first; with no name it uses the patrol settings as they are. The expression patroldone[] says when a lap has been walked (set 'When every room has been walked' to Stop).

Fields: `n=saved patrol (s)`

### Vendor at NPC  (id 105)

A whole vendor visit (Items > Vendor): sells, buys and banks by the profile (empty: the one named after the vendor). The condition "Vendor visit finished" says how it went.

Fields: `n=NPC (s)`; `p=profile (s)`

## MelkTank options a meta can get / set

Used by *Get MT option* / *Set MT option* (and `/mt set`):

- `EnableCombat` - combat
- `EnableLooting` - looting
- `EnableBuffing` - buffing
- `EnableNav` - nav
- `EnableMeta` - the meta
- `EnableSummoning` - summoning
- `EnableDoors` - doors
