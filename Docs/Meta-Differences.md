# Metas: MelkTank compared with VTank and UtilityBelt

*Hand-written from the source; the complete lists are in [Meta-Conditions-Actions.md](Meta-Conditions-Actions.md) and [Meta-Expressions.md](Meta-Expressions.md).*

## Files

- MelkTank reads and writes VTank's own `.met` meta format (a `CondAct` table of conditions and actions). A meta made for VTank loads. A meta saved by MelkTank keeps the same layout, but anything MelkTank-only (below) means nothing to VTank, so don't expect those to load there.
- A state's rules are checked top to bottom each tick; the first whose condition is true runs its action. *Go to state*, *Call state* and *Return from call* work as in VTank. *Call meta* (MelkTank) goes further: it switches to another meta file and comes back to the state you name.

## Expressions

- The expression syntax and function names follow UtilityBelt's: `name[arg, arg]`, `$session`, `@character` and `&global` variables, `wobject...`, `list...`, `dict...`, `coordinate...`, `stopwatch...`.
- MelkTank evaluates expressions itself, so they work the same in the ACGodot client (no UtilityBelt needed) and in retail. The function list in [Meta-Expressions.md](Meta-Expressions.md) is what MelkTank accepts; a UtilityBelt function that isn't on it isn't supported.
- **Preview.** The meta editor shows what an expression would give when you hover it. Functions that *do* something (set a variable, chat, cast, move) are not run in the preview; they're marked **(acts)** in [Meta-Expressions.md](Meta-Expressions.md).
- Functions that are MelkTank's own (not in UtilityBelt): `huntstart`, `huntstop`, `patrolstart`, `patrolstop`, `patroldone`, `vitae`, `lastvendorresult`, `lastvendorsummary`, `vendorbusy`, `vendoropen`, the quest-tracker ones (`getquestktprogress`, `getquestktrequired`, `isrefreshingquests`).

## Conditions and actions MelkTank adds

- Conditions: *Expression*, *Chat capture* (a regex with named groups that become variables), *Someone's nearby*, *Bluetooth device connected*, *Phone trigger 1-5* (set from the phone app or any HTTP call to the phone service), *Vendor visit finished*, *Time left on spell*, *Burden %*, *Seconds in state (persistent)*, and more: see the list.
- Actions: *Alert on phone*, *Hunt an area*, *Patrol a dungeon*, *Vendor at NPC*, *Load route* (by name, so editing the route changes the meta), *Create view* / *Destroy view* (a window of buttons from XML), *Get / Set MT option*.

## What's different from the old retail setup

- VTank's own setting and meta functions (`vtgetsetting`, `vtsetsetting`, `vtgetmetastate`, `vtsetmetastate`...) are accepted by the expression evaluator so old metas run; they read and set MelkTank's equivalents.
- Navigation routes are MelkTank's own (`.mtnav`); VTank's `.nav` files are read as well.
