# MelkTank meta expressions: functions

Generated from MelkTank b1194. Expressions are used by the *Expression* condition and the *Expression* / *Chat expression* actions, and in the meta editor's hover previews.

## Syntax

- A call is `name[arg, arg]` - square brackets, arguments separated by commas: `getvar[count] >= 3`, `ifthen[getvar[combatwas] == 1, chatbox[`/mtank on`], 0]`.
- Text goes in backticks (`like this`) or quotes. `&&`, `||`, `==`, `!=`, `<`, `>`, `+ - * /` work as you'd expect.
- Variables: `$name` lasts until you log out, `@name` is saved for the character, `&name` is saved for every character (they're the same as `getvar` / `getpvar` / `getgvar`).
- Function names are not case sensitive. The names follow UtilityBelt's expression functions; a few are MelkTank's own (marked below).
- **(acts)** = the function does something (sets, sends, casts, moves). In the editor's hover preview these are shown but not run.

## Variables

`var` = this session (forgotten at logout, written `$name`), `pvar` = saved per character (`@name`), `gvar` = saved for every character (`&name`).

- `clearallgvars` **(acts)**
- `clearallpvars` **(acts)**
- `clearallvars` **(acts)**
- `cleargvar` **(acts)**
- `clearpvar` **(acts)**
- `clearvar` **(acts)**
- `getgvar`
- `getpvar`
- `getvar`
- `setgvar` **(acts)**
- `setpvar` **(acts)**
- `setvar` **(acts)**
- `testgvar`
- `testpvar`
- `testvar`
- `touchgvar` **(acts)**
- `touchpvar` **(acts)**
- `touchvar` **(acts)**

## Flow, text and numbers

- `abs`
- `acos`
- `asin`
- `atan`
- `ceiling`
- `chatbox` **(acts)**
- `chatboxpaste` **(acts)**
- `chr`
- `clearexec` **(acts)**
- `cnumber`
- `cos`
- `cosh`
- `cstr`
- `cstrf`
- `delayexec` **(acts)**
- `echo` **(acts)**
- `exec` **(acts)**
- `floor`
- `getdatetimelocal`
- `getdatetimeutc`
- `getregexmatch`
- `getunixtime`
- `hexstr`
- `ifthen`
- `iif`
- `isfalse`
- `istrue`
- `ord`
- `randint`
- `round`
- `sin`
- `sinh`
- `sqrt`
- `stopwatchcreate`
- `stopwatchelapsedseconds`
- `stopwatchstart` **(acts)**
- `stopwatchstop` **(acts)**
- `strlen`
- `tan`
- `tanh`
- `tostring`

## Lists, dictionaries and coordinates

- `coordinatedistanceflat`
- `coordinatedistancewithz`
- `coordinategetns`
- `coordinategetwe`
- `coordinategetz`
- `coordinateparse`
- `coordinatetostring`
- `dictadditem` **(acts)**
- `dictclear` **(acts)**
- `dictcopy`
- `dictcreate`
- `dictgetitem`
- `dicthaskey`
- `dictkeys`
- `dictremovekey` **(acts)**
- `dictsize`
- `dictvalues`
- `listadd` **(acts)**
- `listclear` **(acts)**
- `listcontains`
- `listcopy`
- `listcount`
- `listcreate`
- `listfilter`
- `listfromrange`
- `listgetitem`
- `listindexof`
- `listinsert` **(acts)**
- `listlastindexof`
- `listmap`
- `listpop` **(acts)**
- `listreduce`
- `listremove` **(acts)**
- `listremoveat` **(acts)**
- `listreverse` **(acts)**
- `listsort` **(acts)**

## You and your character

- `getcharacterindex`
- `getcharattribute_base`
- `getcharattribute_buffed`
- `getcharboolprop`
- `getcharburden`
- `getchardoubleprop`
- `getcharintprop`
- `getcharskill_base`
- `getcharskill_buffed`
- `getcharskill_traininglevel`
- `getcharstringprop`
- `getcharvital_base`
- `getcharvital_buffedmax`
- `getcharvital_current`
- `getcombatstate`
- `getcontaineritemcount`
- `getequippedweapontype`
- `getfreecontainerslots`
- `getfreeitemslots`
- `getheading`
- `getheadingto`
- `getinventorycountbytemplatetype`
- `getisspellknown`
- `getitemcountininventorybyname`
- `getitemcountininventorybynamerx`
- `getplayercoordinates`
- `getplayerlandblock`
- `getplayerlandcell`
- `gettier`
- `getworldname`
- `iscasting`
- `isportaling`
- `magic` **(acts)**
- `melee` **(acts)**
- `missile` **(acts)**
- `peace` **(acts)**
- `setcombatstate` **(acts)**
- `spellname`

## World objects (items, monsters, players)

- `getobjectinternaltype`
- `wobjectfindall`
- `wobjectfindallbycontainer`
- `wobjectfindallbynamerx`
- `wobjectfindallbyobjectclass`
- `wobjectfindallbytemplatetype`
- `wobjectfindallinventory`
- `wobjectfindallinventorybynamerx`
- `wobjectfindallinventorybyobjectclass`
- `wobjectfindallinventorybytemplatetype`
- `wobjectfindalllandscape`
- `wobjectfindalllandscapebynamerx`
- `wobjectfindalllandscapebyobjectclass`
- `wobjectfindalllandscapebytemplatetype`
- `wobjectfindbyid`
- `wobjectfindininventorybyname`
- `wobjectfindininventorybynamerx`
- `wobjectfindininventorybytemplatetype`
- `wobjectfindnearestbynameandobjectclass`
- `wobjectfindnearestbyobjectclass`
- `wobjectfindnearestbytemplatetype`
- `wobjectfindnearestdoor`
- `wobjectfindnearestmonster`
- `wobjectgetactivespellids`
- `wobjectgetboolprop`
- `wobjectgetdoubleprop`
- `wobjectgethealth`
- `wobjectgetid`
- `wobjectgetintprop`
- `wobjectgetisdooropen`
- `wobjectgetname`
- `wobjectgetobjectclass`
- `wobjectgetopencontainer`
- `wobjectgetphysicscoordinates`
- `wobjectgetplayer`
- `wobjectgetselection`
- `wobjectgetspellids`
- `wobjectgetstringprop`
- `wobjectgettemplatetype`
- `wobjecthasdata`
- `wobjectisvalid`
- `wobjectlastidtime`
- `wobjectrequestdata` **(acts)**

## Fellowship, quests, vendors

- `getfellownames`
- `getfellowshipcount`
- `getfellowshipisleader`
- `getfellowshipisopen`
- `getfellowshipleaderid`
- `getfellowshiplocked`
- `getfellowshipstatus`
- `getquestktprogress` *(MelkTank's own)*
- `getquestktrequired` *(MelkTank's own)*
- `getqueststatus`
- `isrefreshingquests` *(MelkTank's own)*
- `lastvendorresult` *(MelkTank's own)*
- `lastvendorsummary` *(MelkTank's own)*
- `testquestflag`
- `vendorbusy` *(MelkTank's own)*
- `vendoropen` **(acts)** *(MelkTank's own)*

## Actions on the game and MelkTank

- `actiontryapplyitem` **(acts)**
- `actiontrycastbyid` **(acts)**
- `actiontrycastbyidontarget` **(acts)**
- `actiontrydrop` **(acts)**
- `actiontryequipanywand` **(acts)**
- `actiontrygiveitem` **(acts)**
- `actiontryselect` **(acts)**
- `actiontryuseitem` **(acts)**
- `backward` **(acts)**
- `clearmotion` **(acts)**
- `forward` **(acts)**
- `getbusystate` *(MelkTank's own)*
- `huntdistance`
- `huntstart` **(acts)** *(MelkTank's own)*
- `huntstop` **(acts)** *(MelkTank's own)*
- `patroldone` *(MelkTank's own)*
- `patrolstart` **(acts)** *(MelkTank's own)*
- `patrolstop` **(acts)** *(MelkTank's own)*
- `setmotion` **(acts)**
- `statushud` **(acts)**
- `statushudcolored` **(acts)**
- `strafeleft` **(acts)**
- `straferight` **(acts)**
- `turnleft` **(acts)**
- `turnright` **(acts)**
- `uboptget`
- `uboptset` **(acts)**
- `uigetcontrol`
- `uisetlabel` **(acts)**
- `uisetvisible` **(acts)**
- `uiviewexists`
- `uiviewvisible`
- `vitae` *(MelkTank's own)*
- `vtgetmeta`
- `vtgetmetastate`
- `vtgetsetting`
- `vtmacroenabled`
- `vtsetmetastate` **(acts)**
- `vtsetsetting` **(acts)**
- `walk` **(acts)**

See [Meta-Differences.md](Meta-Differences.md) for where metas differ from VTank and UtilityBelt.
