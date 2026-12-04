Jericho Co-op+ for Clive Barker's Jericho
==============================================================================

ENGLISH
-------

Co-op for the Clive Barker's Jericho (2007, PC) campaign, 2-4 players. Each player controls
one squad member, the AI drives the rest. The host runs the world and the story; the others
join it. More than a co-op mode: where the squad splits, the players who stay behind get
their own story content (waves to hold, the Stations of the Path, the Lost Patrol as a
parallel branch); the host is Ross's soul and the second player Jones's astral projection,
both moving between bodies, the others keep their character. It also brings settings the
game lacks (display mode with a borderless window, refresh rate, aspect ratios up to 32:9),
fixes, six languages, and works with SMOD, "Clive Upscaler's Jericho" and DXVK.

Every problem found in tests and code reviews is fixed. The whole campaign, every story split
and the Lost Patrol run through in tests with two real games on two PCs; people have played
missions 1-8 so far. Please report problems (see below).

New in 0.3.7
- When a player leaves the game (Exit game, the window's close button, Alt+F4) the other players are
  told at once: their body of that player goes back to the AI within a few seconds. Before, nothing
  was sent when the game closed, and on a LAN game the partner waited about two minutes (the network's
  timeout) with the leaver's body standing frozen; on Steam it was a few seconds already.
- Not fixed, known: in split screen the red "veins" picture of low health is one picture for the whole
  screen, driven by player 2's body only (player 1 low shows nothing, player 2 low covers both halves).
  A crash or a killed process cannot say goodbye: the partner waits for the network timeout.
- Seen in the running game with two test PCs: the leaver's game closed by the game's own exit call
  and by the window's close message; the partner saw it after 4 seconds each time (LAN, and Steam
  between two accounts); before the change 109 and 116 seconds on the LAN. Not verified: the "Exit game" menu item and Alt+F4 by
  hand, a session with three or four players, the owner's Steam copy. People have not played 0.3.7 yet.

New in 0.3.6
- Co-op page in the pause menu (a "Co-op" row before Options, in every session): who plays and as whom
  (with the ping), the mod's name, version and link at the top, "Player 2" on / off on a split screen
  (off gives his character back to the AI at once; on waits for a moment without a scene), the input
  device of each player on this PC (Auto, Keyboard + mouse, Gamepad 1 / 2; a gamepad both want goes to
  the one who chose it last), the nickname, and for the host "Remove player..." (with a question) and
  "Rules..." (enemy toughness, AI squadmates, QTE, special actions, cutscenes: changed live for everyone;
  the other players see them, read-only). Everything is reachable with the keyboard and mouse alone.
- The mod's name, version and link are shown in the main menu at the start (as before) and now also on
  the pause menu's co-op page.
- Split screen layout: besides one view above the other (the default) the two views can stand side by
  side, each in a tall half, with its own HUD in the half's middle and the corner items (weapon, squad,
  health) at the half's top and bottom edges. A row "Split layout" in the game's Video screen (applied
  with Accept) and on the pause menu's co-op page (applied when the menu closes); the existing
  "Split screen" row still chooses fill / closer / whole picture for either layout.
- Not verified in 0.3.6: a nickname typed with a real keyboard on the pause page (the text was
  set from the test console, then applied and sent by the mod); the notice text a removed player
  sees in the main menu; the page's input rows on a second PC of a network session; the pause page
  and the side by side layout operated with the mouse (they are ordinary menu items) and with
  Steam as the network; Player 2 switched on during a cutscene; the side by side layout on
  4:3, 21:9 or wider windows (16:9 windows of 1280x720 and 1920x1080 were seen) and with SMOD's
  pop-ups; German, French, Spanish and Italian accented letters in the game's own font (the test
  copies are the Russian edition, whose font shows Cyrillic letters in their place). A partner
  standing in the outer quarter of a filled half gets the side marker (an arrow with the
  distance) instead of a nameplate. People have not played 0.3.6 yet.

New in 0.3.5
- Joining a running game: a player who joins from the lobby's join screen while the host is
  already in a level gets that level with the host's progress, a free character, and the
  enemies (the ones already killed included), doors and breakables as the host has them.
  Up to 0.3.4 such a player waited in an empty lobby.
- Nanna and Utu (Sum_Ziggurat_Meat): their heart state (shielded, covered, exposed) now reaches
  every PC; up to 0.3.4 a joining player's copy of them stayed shielded and the player's shots
  at them did not register.

New in 0.3.4
- Split screen: each player sees the other player's reloads, strikes and powers on their
  character (up to 0.3.3 the character stood still and only its own player saw the action).
- Skipping a cutscene: every player votes, the split screen player 2 too (with their own START;
  the keyboard's Esc is player 1's). The line "Skip scene: 1 of 2 players" now shows over the
  scene and names the player on this PC who still has to press.
- Level start: the black "Waiting for ..." screen names the players who are still loading.
- Cole's grenades and mines are seen on every PC (the flight and the blast); the damage is
  counted once, by the PC of the player who threw them.
- A partner off the screen gets a marker at the side of the view ("< Name 25 m"), in each split
  screen half too.
- Joining players earn the game's artwork unlocks too: their melee, ghost bullet and grenade
  kills count for them, and the level pictures the host unlocks at a level's end unlock for
  everyone.

Requirements
- Your own copy of the game. Tested: retail DVD release (Jericho.exe SHA-256
  7fb5b759823283a83b685adc4848289a149f520ddbab6dbc7f9e6131b15d2a62), Windows 10 and 11.
  A licensed copy is recommended; on other versions stable work is not guaranteed.
- Every player needs the same mod version (the lobby says so when they differ).

Install
1. Run "jericho-coop-setup-<version>.exe" (one file, nothing to extract: it unpacks itself into a
   temporary folder, starts the installer and deletes the folder afterwards), or extract the .zip
   anywhere and run "Install Co-op.bat" (the same installer). It finds the game folder (or asks
   for it; the exe also looks in the folder it lies in), keeps a copy of every file it replaces
   (in <game>\coop-backup) and installs the mod.
   Its window shows each step and a progress bar; building the cutscene animations from your
   game files takes 2-5 minutes (the minutes left are shown). Running it again updates the mod
   or removes it. It updates any earlier version of the mod, from the first test build (0.1.0)
   on, leaving none of its files behind. Its language is Windows' (English, Russian, German, French, Spanish,
   Italian), or pick one in the list at its top.
2. Start the game with the "Jericho Co-op+" shortcut the installer puts on the desktop and in the
   Start menu (the game's icon with a red co-op badge), or as usual. The main menu has a
   "Co-op" entry.
The setup exe is NOT digitally signed (the project has no code-signing certificate): Windows
SmartScreen will probably say "Windows protected your PC" ("More info" -> "Run anyway") and an
antivirus may complain about a self-unpacking program. It holds exactly the same .zip as the
release (its SHA-256 is on the release page; nothing is downloaded, no game files are inside) and
only unpacks it into %TEMP%, starts the PowerShell installer from there and deletes the folder
afterwards. To look inside first, run it from a command prompt as
"jericho-coop-setup-<version>.exe --extract <empty folder>": it only unpacks, nothing is started.
If the exe is blocked, the .zip + "Install Co-op.bat" does the same. A message box appears when it
cannot unpack, when PowerShell cannot be started or when the installer window did not start (in
Windows' language; the exe knows 16 languages).
Updates: the shortcut first asks GitHub for the newest release of the mod (a second or two;
offline, the game simply starts). When there is a newer one, it downloads it (checked against
the release's SHA-256), runs its installer for your game folder and then starts the game. A log
is in <game>\coop\launcher-log.txt. Starting the game any other way skips this check.
Languages: the mod's menus and hints (and SMOD's) follow the game's language setting: English,
Russian, German, French, Spanish or Italian.
No mouse needed: the game itself refuses to start without one; on a PC with gamepads only the
mod gives it a mouse that never moves.
Uninstall: "Uninstall Co-op.bat" in the game folder - removes the mod and puts the replaced
files back. What the installer changes in the game: it marks the game's exe as able to use
4 GB of memory instead of 2 (large address aware; only the retail exe, the original is kept and
put back on uninstall) and builds Pack1.packed (cutscene animations, Ross's model) from your
game files. Single-player saves are not touched.
By hand: copy the contents of the "files" folder into the game folder (back up bin\dinput8.dll
if there is one).

Play
- Host: Co-op -> Host game -> pick a chapter (or Continue) -> Create session. In the lobby
  everyone picks a character and a nickname and presses Ready; the host presses Start.
  A nickname can have Latin and Cyrillic letters (up to 16); a game whose font lacks a letter
  shows it in its own alphabet (a Russian name in Latin letters on a German game, "Jürgen" as
  "Jurgen" on the Russian one). Without a nickname every screen names the player in its own
  language (Host, Player 2).
  Session settings (host): difficulty, enemy toughness, who does character-only actions,
  QTEs, how much damage the AI squadmates take, and the cutscene view (below).
- The host picks the network when creating the game ("Network" row): local network or Steam.
  Each has its own way in:
- Local network: Co-op -> Join (local network) -> pick a game from the list or type the
  host's IP -> Connect. Ports UDP 28100 (game) and UDP 28199 (finding games on the local
  network); allow the game in Windows Firewall. Over the internet the host forwards UDP 28100
  on the router, or play over a virtual LAN (Radmin VPN, ZeroTier...) and connect to its IP.
- Steam: no ports or IPs. Steam must be running on every PC and the players must be Steam
  friends. Co-op -> Join through Steam lists your friends' games; or the host picks you in the
  lobby's "Invite friends (Steam)" list and you accept the invite in Steam while your game is
  on that Join through Steam screen. Steam shows the players as playing "Spacewar" (Valve's
  free sample app the mod runs as, see STEAM-NOTICE.txt). If Steam does not connect, the local
  network way still works.

How it works
- Act 1: the host plays Ross (as in the original), then Delgado after his death. Nobody
  switches bodies while Ross lives.
- Who you are: the host is Ross's soul and the second player (the first to join, or the split
  screen player 2 when nobody joined) is Jones's astral projection (in the game Jones can
  project himself into others). Both switch between the squad's bodies as in the original
  (squad menu, or aim at a squad member and press the switch key), from the scene at the big
  gates on. The third and fourth players are the squad members themselves: they keep the
  character they picked (the others are greyed out in their squad menu) and move only when
  they have to (the story takes their character, no Rawlings left to revive them, no body
  left: a spirit). While Jones is lost, possessed or caged, the second player's projection
  is cut and they stay in the body they are in.
- A downed player moves into a free squad member; during a story split (the squad split up
  by the story) only into one on their own side, else they wait for Rawlings.
- Only Rawlings revives downed players (human or AI), as in the original.
- Squad choice at a story split: before the squad splits, every player (the host too) sees one
  screen with the groups, their members and who picks what; choose with the stick/arrows and A/Enter
  (or keys 1-3) within about 25 s; if you do nothing you stay with your character. Shown at every
  split: Act 1 (the tomb, the city, the bunker; the player who holds Ross stays), Brandenburg, the
  Escalada split (Cru_Sewers), the fire hall (Rom_Caldarium), the pillboxes, the abyss, the final
  and the Lost Patrol. On split screen player 2 chooses with gamepad 2. Two players who want each
  other's characters swap them. The host cannot join the Lost Patrol (the host's game runs the
  main group).
- A downed player with nobody to move into watches a living player from behind (third person):
  stick or arrows (or A / D, the left mouse button) switch the player, the right stick or mouse
  looks around; the camera keeps clear of walls; it ends on revive.
- Enemies hurt every player the way they hurt the host: bullets, blows, flames (a flamethrower sets
  a joining player alight), missiles (pilums, bolts, blades, fireballs, mortar shells) and the
  bosses' own attacks. Enemy life is the same on both PCs.
- Everything that moves on the other PC (the other players' and the AI's characters, enemies) is
  drawn smoothly: the movement follows the host's states along a smoothed path, about 0.2 s behind
  and without the old stop-and-go; props the host moved glide to their place.
- Squad members are solid, as in the single-player game: your character no longer walks through
  another player's or the AI's character.
- Doors and invisible blockers are kept the same on every PC (a blocker that a PC's own script
  switched back is set to the host's state again within a second; any other difference heals in
  about ten seconds): fewer "invisible walls".
- The "character flies / stuck / snaps back and forth" storm after a Delgado-only door or lever
  (Rom_Outskirts and others) is fixed.
- Allies' animations are shown on every PC, for players' and for the AI's characters: shots of every
  weapon (the second weapon too: Delgado's Raging Bull, Black's grenade launcher, Cole's mines,
  Jones' shotgun, Rawlings' pistols, Church's sabre strikes), reloads, fire modes and Rawlings'
  pistol loads, melee, Black's telekinesis, Church's spell, Rawlings' healing and Vlad's curse,
  cover, dazed, trance, astral and possession states, the dragon of Delgado (the case opens,
  the spirit flies out) and his fire barrier, hurdles and climbs as a run on the spot; Cole's
  grenade throw no longer makes a second grenade on the other PC. Where the game has no
  third-person action for a first-person one (orders, switching the fire mode, levers, doors,
  Cole's detonator, landing, quick-time strikes) the character plays the nearest existing
  gesture instead, so the other players see that something happened (the switches that turn
  each group off are in the repository: docs/ally-animations.md).
- Logs: the last five sessions are kept as coop.log (now) and coop.1.log ... coop.4.log; a start
  that only reached the menu does not push the older ones out.
- When the story walks a character a player holds, the player is offered to walk there first (the
  host's too); the squad takes over only after the time is up (or at once / never, per the
  lobby setting).
- Cole's and Black's slow motion slows the world for everyone; players keep their speed.
- Everyone sees the cutscenes at the same time, with the original camera; a scene seen through
  another character's eyes is captioned "Through X's eyes". A scene is skipped only when every
  player pressed Esc.
- Cutscene view (session setting): "original camera" (default) or "own eyes (experimental)":
  each player watches a first-person scene from their own character, with the scene's
  character shown as a full model. The view is directed: you look at whoever speaks, answer
  the one who spoke when your character talks, and follow what the scene shows otherwise;
  where your character's eyes cannot see the scene (a wall, someone in your face, the
  helicopter going down) the original camera takes over for that moment. The scene's
  character walks where the game only moved its camera. Still experimental: the sets were
  made for one camera. Its animations are built by the installer from your game files (the
  Python it needs comes with the mod, nothing to install).
- QTEs (session setting): "as in the game" - seen and played only by the player of the scene's
  character; "automatic" - they pass by themselves; "all players, one success" - everyone gets
  the QTE and it passes when at least one player succeeds.
- Character-only actions: the players are offered to take that character; if nobody does
  within 30 s, the AI does it (lobby setting).
- Squad orders ("Follow me" / "Hold position"): each fire team follows one player. Act 1, while
  Ross lives: Ross's player leads everyone. Otherwise Alpha (Jones, Cole, Delgado) and Omega
  (Church, Rawlings, Black) are each led by the first player (host, then the first client, then
  the others) whose character is in it; a team without a player in it goes to the first player
  who leads nothing yet. So two players lead a team each; a third and fourth lead none. When
  the squad is split up (a story split, a branch), AI members follow the player they are with.
  An order for a team someone else leads says who leads it.
- Breakable and movable objects (crates, barrels, bottles, lamps...) are the same for everyone:
  broken by anyone, broken everywhere; pushed or thrown, at rest in the same place.
- A story action of a character a player holds (Black's telekinesis on the prologue's rubble,
  for example) is that player's: a hint shows where to go; use a power there (or just stand
  there a moment). If they do not within 25 s, the AI walks the character there and does it.
- Cut off from the squad (the story shuts a door or a passage behind whoever goes first, or you
  are far away for a while)? A hint offers to hold T (gamepad: both sticks pressed) to be put
  next to the host's character.
- With more players than living squad members (or when the story takes a character away), a
  player becomes a "spirit": flies near the squad, marks enemies and can take a free body.
- Every player's powers act in the host's world (telekinesis, runes, fire, ghost bullets,
  Ababanili...), and doors, destroyed objects and the other players' and enemies' movement are
  the same on every screen.
- Co-op saves are kept apart from single-player ones: Documents\Codemasters\Clive Barker's
  Jericho\Coop. The single-player profile is not touched during a session.

SMOD
The co-op mod works next to SMOD (SkacikPL's mod pack) and finds it by itself; the lobby marks
the players who have it with [SMOD].
- Every player has SMOD: the session plays by the host's SMOD settings (its autoexec.lua):
  damage, head hits, damage the AI squadmates take, squad health, ironman and the checkpoint
  heal, the same on every machine. The host can turn this off in Session settings ("Rules").
- Not every player has SMOD: everyone plays by the game's own rules, so players with and
  without SMOD get the same game.
- Always off in a session: SMOD's pause and time scale, slow motion in the squad menu and its
  cheat/debug menus (they would stop the world for everyone or act on one machine only).
- Each player's own: FOV, lights, flashlight look, crosshair, recoil, the health counter.
- The others see your SMOD jump (even without SMOD).
- Every player's flashlight shows on the other screens as a beam from their weapon (with or
  without SMOD).
SMOD's own texts follow the game language.
SMOD sets the game's language itself at every start (its autoexec.lua: SelectedLanguage =
"English", and it skips the game's language screen), so with SMOD the game and the co-op texts
are in English. For German, French, Italian or Spanish write "German", "French", "Italian" or
"Spanish" there (SMOD's own comment on that line lists them); co-op follows. The co-op mod never
changes SMOD's files; the installer says this in German, French, Spanish and Italian. The
Russian release stays Russian with "English" (its "English" texts are the Russian ones).

SMOD Add-ons (PHM2D, nexusmods.com/clivebarkersjericho/mods/11, on top of SMOD)
The co-op mod finds them by itself; the lobby marks the players who have them with [SMOD+]. Their files
are yours: the installer never touches or copies them.
- Their third-person view (keys P and O) works for you alone. It is refused in split screen, in a
  cutscene and while you are down, and a player in it is put back into first person when one of
  these begins.
- Always off in a session: Jones' near-death slow motion, the astral slow motion and the F8 "easy
  QTE" switch (they would act on one machine only; the lobby's QTE setting rules).
- What a player does in third person (the dragon, the fire barrier, ghost heal, Vlad's curse,
  telekinesis, Church's spell) is shown to the others like any other body's action.
- Checked in the game: version 1.1 (SMOD 1.0.5) next to this mod, the add-on's third-person Delgado
  (pistol, dragon, fire barrier) as the other player sees it. Not checked: the add-ons on both PCs
  at once, split screen with them, cutscenes in third person.
- Their balance numbers (health, damage, ammo, speed) are each player's own, like SMOD's looks.

Upscaled textures (Clive Upscaler's Jericho)
"Clive Upscaler's Jericho" (nexusmods.com/clivebarkersjericho/mods/8, 2x textures) works with
the co-op mod. It needs SMOD and DXVK: put x32\d3d9.dll of DXVK (the Windows build; 3.1.1
checked) into the game's bin folder. Ross's model for the other players in Act 1 gets the
upscaled textures too. Checked: all 33 levels loaded one after another, split screen, F11 clips.

Other mods with a dinput8.dll (ASI loaders)
The co-op mod is bin\dinput8.dll. Another mod's dinput8.dll that is there already (an ASI loader
such as Ultimate ASI Loader, the dinput8.dll most ASI mods come with, or any other) is kept in
coop-backup and is off while co-op is installed; with an ASI loader its plugins (bin\scripts,
bin\plugins) are off too. The installer's result says so. Removing co-op puts it back. The loader
cannot run under another name for this game: Windows applies its compatibility settings to
Jericho.exe and loads its own winmm.dll first, so an ASI loader placed as bin\winmm.dll is never
loaded, with or without co-op (seen on Windows 10 and 11). A dinput8.dll another mod puts over
co-op's later is kept: the next install or update of co-op keeps it as the original, the
uninstaller leaves it in place. Other DLLs such mods use (d3d9.dll of DXVK or SMOD, dsound.dll,
version.dll, xinput1_3.dll, winmm.dll) are not touched. Checked in the game with Ultimate ASI
Loader 10.0.2 and a test plugin as bin\dinput8.dll: co-op installed over it starts, removing co-op
puts every file back as it was.

Screen: aspect ratio, display mode, refresh rate
Main menu Configuration -> Video -> Aspect ratio: Auto (default: from the screen resolution),
4:3, 5:4, 16:10, 16:9, 21:9 (2560x1080), 21:9 (3440x1440), 32:9. The choice is kept by the mod
(the game's player profile used to put its own value back at the main menu, so editing game.cfg
did not hold).
Split screen (the same screen): Fill (default), Fill (closer) or Whole picture; see Split screen.
Display mode (the same screen): Full screen, Window, or Borderless window (a window without a
frame over the whole monitor; the picture is drawn at the chosen resolution and stretched, so
pick your monitor's own resolution). It changes at the next start of the game. With SMOD its
autoexec.lua (FullScreen) decides full screen; the window can still be borderless.
Refresh rate (the same screen): Auto (the game's default) or one your monitor has at the
resolution, in full screen.

Split screen
A second player on the same PC, in the same game: the screen is split in two, one view above the
other (the default) or side by side (see "Layout" below), each player with their own view and HUD. In the lobby pick "Player 2 (gamepad)" and their
character; it works in a hosted game and when you join one (up to 4 players in a session).
- Gamepads: with two connected, player 1 uses the first (and keyboard + mouse), player 2 the
  second; with one connected, it is player 2's and player 1 plays with keyboard + mouse. A
  gamepad plugged in or out during play is assigned again within a few seconds (player 2 first).
  The rows "Input device" / "Player 1 input" / "Player 2 input" on the pause menu's Co-op page
  change that: Auto (the rule above), Keyboard + mouse (player 1) or Gamepad 1 / 2 for each
  player on this PC; a gamepad both want stays with the one who chose it last.
- In menus and cutscenes the screen is whole again and both gamepads work there.
- When player 2 takes a squad member whose first-person weapon the mod builds for the level
  (in Act 1 everyone's but Ross's), the screen is whole for about a second, each gamepad still
  driving its own player: the game starts that weapon's animations only then (without it,
  player 2 could not reload or attack after the first magazine).
- How each half shows its view: Configuration -> Video -> Split screen. Fill (default): the
  half is filled with a view wider and less high than the whole screen's. Fill (closer): things
  look larger, with less around them (a weapon held low, such as Delgado's minigun, is cut more
  at the bottom). Whole picture: the whole normal picture at half size, black bars at the sides.
  The choice applies after Accept on the Configuration screen. In every view the HUD keeps its
  normal shape: its corners (weapons and ammo, powers, squad, SMOD's health) sit at the screen's
  edges and only the crosshair, messages and subtitles stay in the middle.
- Layout (0.3.6): Configuration -> Video -> "Split layout" (also a row on the pause menu's Co-op
  page) chooses top / bottom (default) or side by side: each player gets a tall half, the HUD
  sits in the middle of the half and its corner items (weapon and ammo, powers, squad, health) at
  the half's top and bottom edges. The views above work for both layouts (in the side by side
  layout "Whole picture" leaves black bars above and below). The Video screen applies the choice
  after Accept, the pause page when the menu is closed. Cutscenes and menus are whole screen in
  both. Seen in tests on 1280x720 and 1920x1080 windows; see the
  release notes for what was not.
- Each player sees their own arms and the other player's whole body, and the screen effects
  of a power (blur, colours, noise) only in the half of the player who uses it. Delgado's fire
  barrier flames are not shown in split screen (they would cover both halves); the barrier
  itself works.
- All powers work for both players. Jones's astral projection: while one player projects, the
  other plays on from their gamepad (with a simple crosshair and ammo count: the game hides its
  own HUD then); player 1 on keyboard + mouse only waits meanwhile (the game has one set of
  controls during a projection).
- It uses the game's own split screen leftovers (from the engine's Scrapland days): each frame
  draws one player's view in turn, so each view runs at half the frame rate.

Reports
https://github.com/dolbaras/jericho-coop/issues — what happened, on which level, host or client.
Attach the logs: double-click coop\Collect logs.bat in the game folder. It puts one zip on your
desktop with the mod's logs (Documents\Codemasters\Clive Barker's Jericho\Coop\coop.log, the current
run, and coop.1.log (the last one) ... coop.4.log, the four runs before it; a start that only
reached the menu does not push them out), the game's log.html, the install record and logs, the
mod's version, hashes of the game's exe and of the mod's DLL, Windows, graphics card and driver, and
the names (not the contents) of the files in the mod's folders. It removes your Windows user name,
computer name, folder paths, player names, Steam names and IDs, e-mail and MAC addresses and public
IP addresses, and uploads nothing; open the zip to check it before you attach it. A zip from the
host AND from a client of the same session helps most. From 0.3.3 its window speaks your language
(the game's language from the mod's last log, else Windows'; 16 languages); the zip's report stays
in English for the developers.
Saw it happen? Press F11 right after: the last 30 seconds of the game are saved as a video
(clip-<date>-<time>.avi in the same Coop folder) - attach it too. The mod keeps only what the
game draws, in memory, and writes nothing until F11.


РУССКИЙ
-------

Совместное прохождение кампании Clive Barker's Jericho (2007, PC) на 2-4 игроков.
Каждый игрок управляет своим бойцом отряда, остальными управляет ИИ. Хост ведёт мир и
сюжет, остальные подключаются к нему. Это больше, чем кооп: где отряд разделяется, у
оставшихся игроков свой сюжет (волны, Путь душ Роулингса, «Потерянный патруль» параллельной
веткой); хост — душа Росса, второй игрок — астральная проекция Джонса, оба переселяются
между телами, остальные остаются в своём персонаже. Ещё мод добавляет настройки, которых в
игре нет (режим экрана с окном без рамки, частота обновления, форматы до 32:9), исправления,
шесть языков и работает со SMOD, «Clive Upscaler's Jericho» и DXVK.

Исправлено всё, что нашли тесты и проверки кода. Вся кампания, все сюжетные разделения и
«Потерянный патруль» пройдены в тестах двумя настоящими играми на двух ПК; живые игроки пока
прошли миссии 1-8. Пожалуйста, сообщайте об ошибках (см. ниже).

Новое в 0.3.7
- Когда игрок выходит из игры («Выход из игры», кнопка закрытия окна, Alt+F4), остальные узнают об
  этом сразу: его тело переходит к ИИ в течение нескольких секунд. Раньше при закрытии игры ничего
  не отправлялось, и в игре по локальной сети напарник ждал около двух минут (таймаут сети), пока
  тело ушедшего стояло замёрзшим; в Steam это были и раньше несколько секунд.
- Не исправлено, известно: в разделённом экране красная картинка «вен» при низком здоровье одна на
  весь экран и зависит только от тела игрока 2 (у игрока 1 при низком здоровье ничего нет, у игрока 2
  закрывает обе половины). Сбой или принудительно завершённый процесс попрощаться не может: напарник
  ждёт таймаут сети.
- Проверено в запущенной игре на двух тестовых ПК: игра ушедшего закрыта собственным вызовом
  выхода игры и сообщением закрытия окна; напарник видел это через 4 секунды каждый раз (локальная
  сеть и Steam между двумя аккаунтами); до изменения было 109 и 116 секунд в локальной сети. Не
  проверено: пункт «Выход из игры» и Alt+F4 руками, сессия из трёх-четырёх игроков, копия игры владельца в Steam. Живые игроки
  0.3.7 ещё не играли.

Новое в 0.3.6
- Страница «Совместная игра» в меню паузы (строка перед «Конфигурацией», в любой сессии): кто играет и
  за кого (с пингом), вверху название мода, версия и ссылка, «Игрок 2» вкл / выкл на разделённом
  экране (выкл возвращает его персонажа ИИ сразу; вкл ждёт момента без сцены), устройство ввода
  каждого игрока на этом ПК (Авто, Клавиатура и мышь, Геймпад 1 / 2; геймпад, который хотят оба,
  остаётся у выбравшего последним), ник, а у хоста «Убрать игрока...» (с вопросом) и «Правила...»
  (живучесть врагов, союзники ИИ, QTE, спец. действия, сюжетные сцены: меняются сразу для всех;
  остальные игроки видят их, но не меняют). Всё доступно с клавиатуры и мыши.
- Название мода, версия и ссылка показываются в главном меню при запуске (как раньше), а теперь и
  на странице совместной игры в меню паузы.
- Раскладка разделённого экрана: кроме «один вид над другим» (по умолчанию) два вида можно поставить
  рядом, каждый в высокой половине, со своим интерфейсом посередине половины и угловыми элементами
  (оружие, отряд, здоровье) у верхнего и нижнего краёв половины. Строка «Раскладка» в экране «Видео»
  игры (применяется кнопкой «Принять») и на странице совместной игры в меню паузы (применяется,
  когда меню закрыто); строка «Разделённый экран» по-прежнему выбирает вид: во всю ширину / крупный
  план / весь кадр, для любой раскладки.
- Не проверено в 0.3.6: ник, набранный настоящей клавиатурой на странице паузы (текст задавался
  из тестовой консоли, затем применялся и отправлялся самим модом); текст сообщения, которое
  убранный игрок видит в главном меню; строки ввода страницы на втором ПК сетевой сессии; работа
  страницы паузы и раскладки рядом мышью (это обычные пункты меню) и через Steam; включение
  игрока 2 во время сюжетной сцены; раскладка рядом в окнах 4:3, 21:9 и шире (окна 16:9
  1280x720 и 1920x1080 видели) и со всплывающими окнами SMOD; буквы с диакритикой в немецком,
  французском, испанском и итальянском в шрифте самой игры (тестовые копии — русское издание,
  его шрифт показывает на их месте кириллицу). Напарник во внешней четверти заполненной половины
  получает боковую метку (стрелку с расстоянием) вместо таблички. Живые игроки 0.3.6 ещё не
  играли.

Новое в 0.3.5
- Подключение к идущей игре: игрок, который заходит с экрана подключения лобби, когда хост уже
  в уровне, получает этот уровень с прогрессом хоста, свободного персонажа, а также врагов
  (убитые уже не появляются), двери и разрушаемые объекты в состоянии хоста. До 0.3.4 такой
  игрок ждал в пустом лобби.
- Нанна и Уту (Sum_Ziggurat_Meat): состояние их сердца (под защитой, прикрыто, открыто) теперь
  доходит до всех ПК; до 0.3.4 у подключившегося игрока их копия оставалась под защитой, и его
  выстрелы по ним не засчитывались.

Новое в 0.3.4
- Разделённый экран: каждый игрок видит перезарядку, удары и силы другого игрока на его
  персонаже (до 0.3.3 персонаж стоял на месте, и действие видел только его игрок).
- Пропуск сюжетной сцены: голосует каждый игрок, второй игрок разделённого экрана тоже (своей
  кнопкой START; Esc на клавиатуре — у первого игрока). Строка «Пропуск сцены: 1 из 2 игроков»
  теперь видна поверх сцены и называет игрока на этом ПК, которому ещё нужно нажать.
- Начало уровня: чёрный экран «Ожидание игроков: ...» называет тех, кто ещё загружается.
- Гранаты и мины Коул видны на всех ПК (полёт и взрыв); урон считается один раз, на ПК того,
  кто их бросил.
- Партнёр за краем экрана получает метку сбоку («< Имя 25 m»), и в каждой половине разделённого
  экрана тоже.
- Подключившиеся игроки тоже получают открываемые рисунки игры: их убийства в ближнем бою,
  призрачной пулей и гранатой засчитываются им, а рисунки уровней, которые хост открывает в
  конце уровня, открываются у всех.

Что нужно
- Своя копия игры. Проверено на розничной DVD-версии (Jericho.exe SHA-256
  7fb5b759823283a83b685adc4848289a149f520ddbab6dbc7f9e6131b15d2a62), Windows 10 и 11.
  Рекомендуется лицензионная копия; на других версиях стабильная работа не гарантируется.
- Мод должен стоять у всех игроков, одной и той же версии (если версии разные, лобби об
  этом скажет).

Установка
1. Запустите «jericho-coop-setup-<версия>.exe» (один файл, ничего распаковывать не нужно: он сам
   распаковывается во временную папку, запускает установщик и потом удаляет папку) или распакуйте
   .zip куда угодно и запустите «Install Co-op.bat» (тот же установщик). Он сам найдёт папку игры
   (или спросит её; exe ищет игру и в той папке, где лежит), сохранит копию каждого файла, который
   заменяет (в <папка игры>\coop-backup), и установит мод. В его окне видны шаги и полоса прогресса; сборка анимаций катсцен из ваших
   файлов игры занимает 2-5 минут (показано, сколько осталось). Повторный запуск обновляет мод
   или удаляет его. Он обновляет любую прежнюю версию мода, начиная с первой тестовой (0.1.0),
   не оставляя её файлов. Язык окна — как у Windows (английский, русский, немецкий, французский,
   испанский, итальянский), его можно сменить в списке вверху окна.
2. Запускайте игру ярлыком «Jericho Co-op+», который установщик кладёт на рабочий стол и в меню
   «Пуск» (значок игры с красным знаком коопа), или как обычно. В главном меню появится пункт
   «Совместная игра».
Установочный exe БЕЗ цифровой подписи (у проекта нет сертификата для подписи кода): SmartScreen
Windows, скорее всего, напишет «Windows защитила ваш компьютер» («Подробнее» -> «Выполнить в
любом случае»), а антивирус может ругаться на самораспаковывающуюся программу. В нём ровно тот же
.zip, что и в выпуске (SHA-256 указан на странице выпуска; ничего не скачивается, файлов игры
внутри нет); он только распаковывает его в %TEMP%, запускает оттуда PowerShell-установщик и потом
удаляет папку. Чтобы заглянуть внутрь заранее, запустите его из командной строки:
«jericho-coop-setup-<версия>.exe --extract <пустая папка>» - он только распакует, ничего не
запускается. Если exe блокируется, то же делает .zip + «Install Co-op.bat». Окно с сообщением
появится, если распаковать не удалось, PowerShell не запустился или окно установщика не открылось
(на языке Windows; exe знает 16 языков).
Обновления: ярлык сначала спрашивает у GitHub, вышла ли новая версия мода (секунда-две; без
интернета игра просто запускается). Если вышла, он скачивает её (с проверкой по SHA-256
выпуска), запускает её установщик для вашей папки игры и только потом запускает игру. Журнал —
<папка игры>\coop\launcher-log.txt. При запуске игры другим способом проверки нет.
Языки: меню и подсказки мода (и SMOD) следуют языку игры: английский, русский, немецкий,
французский, испанский или итальянский.
Мышь не нужна: сама игра без мыши не запускается, но на ПК только с геймпадами мод подставляет
ей мышь, которая никогда не двигается.
Удаление: «Uninstall Co-op.bat» в папке игры — удаляет мод и возвращает заменённые файлы.
Что установщик меняет в игре: помечает exe игры как способный использовать 4 ГБ памяти вместо 2
(large address aware; только розничный exe, оригинал сохраняется и возвращается при удалении) и
собирает Pack1.packed (анимации сюжетных сцен, модель Росса) из файлов вашей игры. Одиночные сохранения
не затрагиваются.
Вручную: скопируйте содержимое папки «files» в папку игры (если в bin уже был dinput8.dll,
сохраните его копию).

Как играть
- Хост: «Совместная игра» -> «Создать игру» -> выбрать главу (или «Продолжить») ->
  «Создать сессию». В лобби каждый выбирает персонажа и ник и нажимает «Готов», хост — «Начать».
  В нике могут быть латинские и русские буквы (до 16); игра, в шрифте которой нет буквы,
  показывает её своим алфавитом (русский ник латиницей в немецкой игре, «Jürgen» как «Jurgen» в
  русской). Без ника каждый экран называет игрока на своём языке («Хост», «Игрок 2»).
  «Настройки сессии» (хост): сложность, живучесть врагов, кто делает действия персонажей,
  QTE, сколько урона получают союзники ИИ и вид сюжетных сцен (ниже).
- Сеть хост выбирает при создании игры (строка «Сеть»): локальная сеть или Steam. У каждой
  свой вход:
- Локальная сеть: «Совместная игра» -> «Присоединиться (локальная сеть)» -> выбрать игру из
  списка или ввести IP хоста -> «Подключиться». Порты UDP 28100 (игра) и UDP 28199 (поиск игр
  в локальной сети); разрешите игре доступ в брандмауэре Windows. Через интернет: хосту нужно
  пробросить UDP 28100 на роутере, либо играйте через виртуальную локальную сеть (Radmin VPN,
  ZeroTier и т.п.) и подключайтесь по её IP.
- Steam: без портов и IP. Steam должен быть запущен на каждом ПК, а игроки — быть друзьями в
  Steam. «Совместная игра» -> «Присоединиться через Steam» показывает игры ваших друзей; либо
  хост выбирает вас в списке «Пригласить друзей (Steam)» в лобби, а вы принимаете приглашение
  в Steam, пока в игре открыт экран «Присоединиться через Steam». Steam показывает игроков как
  играющих в «Spacewar» (бесплатное демо-приложение Valve, под которым работает мод, см.
  STEAM-NOTICE.txt). Если через Steam не подключается, локальная сеть по-прежнему работает.

Как устроено
- Акт 1: хост играет за Росса (как в оригинале), после его гибели — за Дельгадо. Пока Росс
  жив, никто не переселяется между телами.
- Кто вы: хост — душа Росса, второй игрок (первый подключившийся или второй игрок сплитскрина,
  если никто не подключился) — астральная проекция Джонса (в игре Джонс умеет вселяться в
  других). Оба переселяются между бойцами отряда, как в оригинале (меню отряда или прицел на
  бойца и клавиша переключения), начиная со сцены у больших ворот. Третий и четвёртый игроки —
  сами бойцы отряда: они остаются в выбранном персонаже (остальные в их меню отряда серые) и
  переходят в другое тело, только когда иначе нельзя (сюжет забирает их персонажа, некому их
  поднять, не осталось тела — тогда дух). Пока Джонс потерян, одержим или в клетке, проекция
  второго игрока обрывается, и он остаётся в том теле, где был.
- Упавший игрок переселяется в свободного бойца; во время сюжетного разделения (сюжет разводит
  отряд) — только в бойца на своей стороне, иначе ждёт Роулингса.
- Поднимать упавших может только Роулингс (игрок или ИИ), как в оригинале.
- Выбор отряда при сюжетном разделении: перед разделением все игроки (и хост) видят один экран с
  группами, их составом и тем, кто что выбирает; выбор стиком или стрелками и A/Enter (или клавишами 1-3)
  примерно за 25 с; если ничего не делать, остаётесь со своим персонажем. Экран показывается на каждом
  разделении: первый акт (гробница, город, бункер; игрок, который держит Росса, остаётся), Бранденбург,
  Эскалада (Cru_Sewers), огненный зал (Rom_Caldarium), доты, бездна, финал и «Потерянный патруль». В
  сплитскрине второй игрок выбирает геймпадом 2. Двое игроков, которые хотят персонажей друг друга,
  меняются ими. Хост в «Потерянный патруль» уйти не может (игра хоста ведёт основную группу).
- Упавший игрок, которому некуда перейти, смотрит за живым игроком сзади (от третьего лица): стик или
  стрелки (или A / D, левая кнопка мыши) переключают игрока, правый стик или мышь осматриваются; камера
  не заходит в стены; наблюдение кончается при поднятии.
- Враги ранят каждого игрока так же, как хоста: пули, удары, огонь (огнемёт поджигает подключившегося
  игрока), снаряды (копья, болты, клинки, огненные шары, мины миномёта) и собственные атаки боссов.
  Здоровье врагов одинаково на обоих ПК.
- Всё, что движется на другом ПК (персонажи других игроков и ИИ, враги), рисуется плавно: движение идёт
  по сглаженному пути через состояния хоста, примерно на 0,2 с позади и без прежних «рывков с
  остановками»; предметы, которые сдвинул хост, плавно доезжают на место.
- Бойцы отряда твёрдые, как в одиночной игре: ваш персонаж больше не проходит сквозь персонажа другого
  игрока или ИИ.
- Двери и невидимые барьеры держатся одинаковыми на всех ПК (барьер, который собственный сценарий ПК
  вернул назад, снова ставится по состоянию хоста меньше чем за секунду; любое другое расхождение
  лечится примерно за десять секунд): меньше «невидимых стен».
- Исправлена «буря»: персонаж улетает / застревает / дёргается туда-сюда после двери или рычага только
  для Дельгадо (Rom_Outskirts и другие).
- Анимации союзников показываются на каждом ПК, для персонажей игроков и ИИ: выстрелы из любого оружия
  (и из второго: «Бешеный бык» Дельгадо, гранатомёт Блэк, мины Коул, дробовик Джонса, пистолеты
  Роулингса, удары сабли Черч), перезарядка, режимы огня и заряды пистолетов Роулингса, ближний бой,
  телекинез Блэк, заклинание Черч, лечение Роулингса и проклятие Влада, укрытие, оглушение, транс,
  астрал и вселение, дракон Дельгадо (футляр раскрывается, дух вылетает) и его огненный барьер,
  прыжки через препятствия и подъёмы как бег на месте; бросок гранаты Коул больше не создаёт вторую
  гранату на другом ПК. Там, где у игры нет действия от третьего лица для действия от первого (приказы,
  смена режима огня, рычаги, двери, подрывник Коул, приземление, удары в QTE), персонаж показывает
  ближайший существующий жест, чтобы остальные видели, что что-то произошло (переключатели групп - в
  репозитории: docs/ally-animations.md).
- Журналы: хранятся последние пять сеансов: coop.log (текущий) и coop.1.log ... coop.4.log; запуск,
  дошедший только до меню, старые не вытесняет.
- Когда сюжет ведёт персонажа, которого держит игрок, игроку сначала предлагают дойти самому (в том числе
  хосту); отряд берёт управление только после времени ожидания (или сразу / никогда, по настройке лобби).
- Замедление времени Коул и Блэк действует на мир для всех, игроки двигаются с обычной скоростью.
- Сюжетные сцены видят все одновременно, оригинальной камерой; если сцена показана глазами
  другого персонажа, вверху подпись «Вид глазами: …». Пропуск сцены — только когда Esc
  нажали все игроки.
- Вид сюжетных сцен (настройка сессии): «камера оригинала» (по умолчанию) или «своими глазами
  (эксп.)»: каждый игрок смотрит сцену от первого лица из глаз своего персонажа, а персонаж
  сцены показан полной моделью. Вид поставлен как режиссура: вы смотрите на того, кто говорит,
  отвечаете взглядом тому, кто говорил, когда говорит ваш персонаж, а в остальное время следите
  за тем, что показывает сцена; где глазами персонажа сцену не увидеть (стена, кто-то вплотную,
  падение вертолёта), на этот момент включается камера оригинала. Персонаж сцены идёт шагом
  там, где игра двигала только его камеру. Режим всё ещё экспериментальный: декорации сделаны
  под одну камеру. Анимации для него установщик собирает из файлов вашей игры (нужный для этого
  Python входит в мод, ставить ничего не нужно).
- QTE (настройка сессии): «как в игре» — видит и проходит только тот, кто играет за персонажа
  сцены; «автоматически» — проходят сами; «все, хватит одного успеха» — QTE получают все
  игроки, и оно пройдено, если справился хотя бы один.
- Действия, которые может сделать только определённый персонаж: игрокам предлагают взять
  этого персонажа, если никто не взял за 30 с — делает ИИ (настраивается в лобби).
- Приказы отряду («За мной» / «Стоять»): каждая группа следует за одним игроком. В акте 1,
  пока жив Росс, всем отрядом командует игрок за Росса. Иначе «Альфой» (Джонс, Коул,
  Дельгадо) и «Омегой» (Черч, Роулингс, Блэк) командует первый игрок (хост, затем первый
  клиент, затем остальные), чей персонаж в этой группе; группа без игроков достаётся первому
  игроку, у которого группы ещё нет. Так двое игроков командуют каждый своей группой, третий
  и четвёртый — никакой. Когда отряд разделён (сюжетное разделение, ответвление), бойцы ИИ
  следуют за игроком, с которым они рядом. Приказ группе, которой командует другой, подскажет,
  кто ею командует.
- Разрушаемые и двигаемые предметы (ящики, бочки, бутылки, лампы...) одинаковы у всех: сломан
  кем угодно — сломан везде; сдвинут или брошен — лежит в одном и том же месте.
- Сюжетное действие персонажа, которого держит игрок (например, телекинез Блэк на завале в
  прологе), — за этим игроком: подсказка покажет, куда подойти; там примените способность (или
  просто постойте секунду). Если за 25 с игрок этого не сделал, персонажа доводит и действует ИИ.
- Отстали от отряда (сюжет закрыл дверь или проход за теми, кто прошёл первым, или вы долго
  далеко)? Подсказка предложит удерживать T (геймпад: оба стика нажаты), чтобы оказаться рядом
  с персонажем хоста.
- Если игроков больше, чем живых бойцов (или персонаж ушёл по сюжету), игрок становится
  «духом»: летает рядом с отрядом, отмечает врагов и может занять свободное тело.
- Способности каждого игрока действуют в мире хоста (телекинез, руны, огонь, призрачные пули,
  Абабанили…), а двери, разрушенные предметы и движение других игроков и врагов на всех
  экранах одинаковые.
- Совместное сохранение отдельно от одиночного: Документы\Codemasters\Clive Barker's
  Jericho\Coop. Одиночный профиль во время сессии не трогается.

SMOD
Мод работает вместе со SMOD (сборка SkacikPL) и сам его распознаёт; в лобби у игроков со SMOD
стоит пометка [SMOD].
- SMOD у всех игроков: в сессии действуют настройки SMOD хоста (его autoexec.lua): урон,
  попадания в голову, урон по союзникам ИИ, здоровье отряда, ironman и лечение на чекпоинтах,
  одинаково на всех машинах. Хост может выключить это в «Настройках сессии» («Правила»).
- SMOD не у всех: у всех правила самой игры, чтобы игроки со SMOD и без него играли в одно
  и то же.
- В сессии всегда выключены: пауза и ускорение времени SMOD, замедление в меню отряда и меню
  читов/отладки (они остановили бы мир для всех или действовали бы только на одной машине).
- У каждого своё: FOV, свет, вид фонаря, прицел, отдача, счётчик здоровья.
- Ваш прыжок SMOD видят остальные (даже без SMOD).
- Фонарь каждого игрока виден на экранах остальных как луч от его оружия (со SMOD и без).
Надписи SMOD показываются на языке игры.
SMOD сам задаёт язык игры при каждом запуске (его autoexec.lua: SelectedLanguage = "English", и
экран выбора языка он пропускает), поэтому со SMOD игра и надписи кооператива на английском.
Для немецкого, французского, итальянского или испанского впишите туда "German", "French",
"Italian" или "Spanish" (их перечисляет комментарий SMOD у этой строки); кооператив следует за
игрой. Файлы SMOD мод не меняет; установщик говорит об этом по-немецки, по-французски,
по-испански и по-итальянски. Русское издание с "English" остаётся русским (его «английские»
тексты и есть русские).

SMOD Add-ons (PHM2D, nexusmods.com/clivebarkersjericho/mods/11, поверх SMOD)
Мод находит их сам; в лобби у игроков с ними стоит пометка [SMOD+]. Их файлы ваши: установщик их не
трогает и не копирует.
- Их вид от третьего лица (клавиши P и O) работает только для вас. В разделённом экране, в
  ролике и пока вы повержены он запрещён, а игрока, который в нём, возвращает в вид от первого
  лица, когда что-то из этого начинается.
- В сессии всегда выключены: замедление Джонса при малом здоровье, замедление астрала и
  переключатель «лёгкого QTE» на F8 (они действовали бы на одной машине; QTE решает лобби).
- То, что игрок делает от третьего лица (дракона, огненный барьер, призрачное лечение, проклятие
  Влада, телекинез, заклинание Черч), остальные видят как действие любого другого тела.
- Проверено в игре: версия 1.1 (SMOD 1.0.5) рядом с этим модом, Дельгадо от третьего лица с
  дополнениями (пистолет, дракон, огненный барьер) глазами другого игрока. Не проверено: дополнения
  на обоих ПК сразу, сплитскрин с ними, ролики от третьего лица.
- Их числа баланса (здоровье, урон, патроны, скорость) у каждого свои, как внешний вид SMOD.

Увеличенные текстуры (Clive Upscaler's Jericho)
«Clive Upscaler's Jericho» (nexusmods.com/clivebarkersjericho/mods/8, текстуры x2) работает с
кооперативом. Ему нужны SMOD и DXVK: положите x32\d3d9.dll из DXVK (сборка для Windows;
проверена 3.1.1) в папку bin игры. Модель Росса для других игроков в акте 1 тоже получает
увеличенные текстуры. Проверено: все 33 уровня загружены подряд, сплитскрин, клипы F11.

Другие моды с dinput8.dll (загрузчики ASI)
Кооператив — это bin\dinput8.dll. dinput8.dll другого мода, который уже там лежит (загрузчик ASI,
например Ultimate ASI Loader — dinput8.dll, с которым приходит большинство модов ASI, или любой
другой), сохраняется в coop-backup и выключен, пока стоит кооператив; у загрузчика ASI выключены
и его плагины (bin\scripts, bin\plugins). Окно результата установщика об этом говорит. Удаление
кооператива возвращает его. Под другим именем загрузчик в этой игре работать не может: Windows
применяет к Jericho.exe свои настройки совместимости и первой загружает свою winmm.dll, поэтому
загрузчик ASI, положенный как bin\winmm.dll, не загружается никогда, с кооперативом или без него
(видно в Windows 10 и 11). dinput8.dll, который другой мод положит поверх кооперативного позже,
сохраняется: следующая установка или обновление кооператива считает его оригиналом, удаление
оставляет его на месте. Другие DLL таких модов (d3d9.dll из DXVK или SMOD, dsound.dll, version.dll,
xinput1_3.dll, winmm.dll) не трогаются. Проверено в игре с Ultimate ASI Loader 10.0.2 и тестовым
плагином как bin\dinput8.dll: кооператив, установленный поверх, запускается, удаление кооператива
возвращает все файлы как были.

Экран: формат, режим экрана, частота обновления
Конфигурация -> Видео -> Формат: Авто (по умолчанию: по разрешению экрана), 4:3, 5:4, 16:10, 16:9,
21:9 (2560x1080), 21:9 (3440x1440), 32:9. Выбор запоминает мод (профиль игрока раньше возвращал
при входе в меню своё значение, поэтому правка game.cfg не держалась).
Разделённый экран (тот же экран): Во всю ширину (по умолчанию), Крупный план или Весь кадр;
см. «Сплитскрин».
Режим экрана (тот же экран): Полный экран, Окно или Окно без рамки (окно без рамки на весь
монитор; картинка рисуется в выбранном разрешении и растягивается, поэтому выберите родное
разрешение монитора). Меняется при следующем запуске игры. Со SMOD полный экран задаёт его
autoexec.lua (FullScreen); окно всё равно можно сделать без рамки.
Частота обновления (строка «Частота», тот же экран): Авто (как у игры) или одна из частот
монитора при этом разрешении, в полном экране.

Сплитскрин
Второй игрок на том же ПК, в той же игре: экран делится на две части, один вид над другим (по
умолчанию) или рядом (см. «Раскладка» ниже), у каждого игрока свой вид и свой HUD. В лобби выберите «Игрок 2 (геймпад)» и его персонажа; работает и в своей
игре, и при подключении к чужой (в сессии до 4 игроков).
- Геймпады: если подключены два, у игрока 1 первый (и клавиатура с мышью), у игрока 2 второй;
  если подключён один, он у игрока 2, а игрок 1 играет клавиатурой и мышью. Геймпад,
  подключённый или отключённый во время игры, назначается заново за несколько секунд (сначала
  игроку 2). Строки «Устройство ввода» / «Игрок 1: ввод» / «Игрок 2: ввод» на странице
  «Совместная игра» меню паузы меняют это: Авто (правило выше), Клавиатура и мышь (игрок 1) или
  Геймпад 1 / 2 для каждого игрока на этом ПК; геймпад, который хотят оба, остаётся у выбравшего
  последним.
- В меню и сюжетных сценах экран снова целый, и там работают оба геймпада.
- Когда игрок 2 берёт бойца, чьё оружие от первого лица мод собирает для уровня (в акте 1 —
  у всех, кроме Росса), экран примерно на секунду становится целым, а каждый геймпад по-прежнему
  управляет своим игроком: только тогда игра запускает анимации этого оружия (без этого игрок 2
  не мог перезарядиться и атаковать после первого магазина).
- Как половина показывает вид: Конфигурация -> Видео -> Разделённый экран. Во всю ширину (по
  умолчанию): половина заполнена, вид шире и ниже, чем на целом экране. Крупный план: половина
  тоже заполнена, всё крупнее, а вокруг видно меньше (низко висящее оружие, например пулемёт Дельгадо, сильнее
  обрезано снизу). Весь кадр: вся обычная картинка в половинном размере, по бокам чёрные полосы.
  Выбор применяется после подтверждения на экране «Конфигурация». В любом виде HUD в своих
  обычных пропорциях: его углы (оружие и патроны, способности, отряд, здоровье SMOD) стоят у
  краёв экрана, а в середине остаются только прицел, сообщения и субтитры.
- Раскладка (0.3.6): Конфигурация -> Видео -> «Раскладка» (есть и строка на странице «Совместная
  игра» меню паузы) выбирает «Сверху и снизу» (по умолчанию) или «Слева и справа»: у каждого игрока
  высокая половина, HUD стоит посередине половины, а угловые элементы (оружие и патроны,
  способности, отряд, здоровье) — у её верхнего и нижнего краёв. Виды выше работают в обеих
  раскладках (в раскладке рядом «Весь кадр» оставляет чёрные полосы сверху и снизу). Экран
  «Видео» применяет выбор после «Принять», страница паузы — когда меню закрыто. Сцены и меню в
  обеих раскладках на весь экран. Проверено в тестах на окнах 1280x720 и 1920x1080; чего не
  проверено — в заметках о выпуске.
- Каждый видит свои руки и второго игрока целиком, а экранные эффекты способностей (размытие,
  цвет, шум) — только в половине того, кто ими пользуется. Пламя огненного барьера Дельгадо в
  сплитскрине не показывается (оно закрыло бы обе половины), сам барьер работает.
- Все способности работают у обоих игроков. Астральная проекция Джонс: пока один игрок в
  проекции, другой играет дальше со своего геймпада (с простым прицелом и счётчиком патронов:
  свой HUD игра в это время прячет); первый игрок на клавиатуре и мыши в это время только ждёт
  (управление во время проекции в игре одно на всех).
- Сделано на остатках сплитскрина самого движка (со времён Scrapland): кадры по очереди рисуют
  вид каждого игрока, поэтому у каждого вида половина частоты кадров.

Сообщить об ошибке
Пишите в https://github.com/dolbaras/jericho-coop/issues : что делали, на каком уровне,
хост вы или клиент. Приложите журналы: дважды щёлкните coop\Collect logs.bat в папке игры. Он
положит на рабочий стол один zip: журналы мода (Документы\Codemasters\Clive Barker's Jericho\Coop\
coop.log — текущий запуск, и coop.1.log (последний) ... coop.4.log — четыре предыдущих; запуск,
дошедший только до меню, их не вытесняет), журнал игры log.html, запись и журналы установки, версию
мода, хеши exe игры и DLL мода, Windows, видеокарту и драйвер и имена (не содержимое) файлов в
папках мода. Он убирает имя пользователя Windows, имя компьютера, пути к папкам, имена игроков,
имена и ID в Steam, адреса e-mail и MAC и публичные IP-адреса и ничего никуда не отправляет;
откройте zip и проверьте его перед отправкой. Больше всего помогают zip хоста И клиента одного сеанса.
С 0.3.3 его окно говорит на вашем языке (язык игры из последнего журнала мода, иначе язык Windows;
16 языков); отчёт внутри zip остаётся на английском для разработчиков.
Увидели ошибку? Сразу нажмите F11: последние 30 секунд игры сохранятся как видео
(clip-<дата>-<время>.avi в той же папке Coop) — приложите и его. Мод хранит только то, что рисует
игра, в памяти, и ничего не записывает до нажатия F11.

License: MIT (LICENSE.txt). ENet 1.3.18 (MIT, ENET-LICENSE.txt). coop\steam_api.dll: Valve's
Steamworks API (STEAM-NOTICE.txt). coop\python: Python 3.12.10's embeddable build from
python.org (PSF license, coop\python\LICENSE.txt), used only by the installer. No game files
are included.
Credits: the Steam option, shared QTEs, smoother movement, door/object and power sync come
from MAK-PIVO's fork (MAK-PIVO/jericho-coop, MIT; no longer public since 2026-10-22), adapted and
tested here.
SMOD is SkacikPL's, SMOD Add-ons are PHM2D's; their authors allowed this mod to be made compatible with
theirs. No file of either is included here.
Благодарности: SMOD - SkacikPL, SMOD Add-ons - PHM2D; их авторы разрешили сделать этот мод совместимым
с их работами. Файлов ни того, ни другого здесь нет.
