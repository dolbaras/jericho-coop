# Releasing

From 0.2.3 on, players start the game with the "Jericho Co-op+" shortcut, which runs
`coop\coop-launcher.ps1` (`tools/launcher.ps1`). Before the game starts it reads
`https://api.github.com/repos/dolbaras/jericho-coop/releases/latest` and installs that release when
its tag is newer than `coop\version.txt`. Publishing a release therefore updates every player who
uses the shortcut the next time they start the game, so a release must be finished and tested
before it goes up.

What the launcher already out there relies on, so every later release keeps it:

- **Tag** `v<major>.<minor>.<patch>` (parsed as a .NET `[version]`), a full release: drafts and
  pre-releases are not "latest" and are never installed.
- **Asset** named `jericho-coop-<version>.zip` (the first asset matching `jericho-coop-*.zip`),
  attached to that release, so its URL is under
  `https://github.com/dolbaras/jericho-coop/releases/download/`. The launcher checks the download
  against the `sha256:` digest GitHub gives for the asset.
- **`coop-installer.ps1` at the root of the zip** (as `tools/package.ps1` builds it), taking
  `-Game <folder> -AutoClose -NoShortcut`: install into that folder with the window, close it by
  itself after a successful install, exit code 0 on success and non-zero on failure;
  `-NoShortcut` refreshes only the shortcuts the install record lists.
- **`files\coop\version.txt`** holding the version without the `v`.
- **`<game>\coop\install.txt`**, the install record the next installer reads: `version=`,
  then one line per `file=`, `backup=`, `chain=` (read from 0.3.2 on, written by none: only an unreleased rel-032 build made such a copy of the player's ASI loader), `built=` and
  `shortcut=`. 0.2.3-0.2.4 wrote all
  shortcuts on one `shortcut=` line joined by spaces (or an empty one with none); from 0.2.5
  the installer splits such a line after each `.lnk` and drops empty ones, and keeps doing so.
- **Installs without a record.** 0.1.0 had no installer (its zip was extracted into the game
  folder): from 0.2.6 the installer recognises it by its files (the proxy DLL's
  `coop_net installed`, `coop\coop.lua`, its root texts by their words), updates and removes it,
  and never keeps an older co-op DLL as the game's original. Keep that detection.

A change to any of these needs a launcher that copes with both the old and the new form, shipped
one release before the old form is dropped.

## Other mods' DLLs: an ASI loader as bin\dinput8.dll (from 0.3.2)

The mod is `bin\dinput8.dll` too. What the installer does with what it finds in `bin\`:

- **`bin\dinput8.dll` of someone else's** (an ASI loader, any other mod): kept in `coop-backup\bin\dinput8.dll` once, replaced, put
  back on uninstall (byte for byte), as up to 0.3.1. New in 0.3.2: the result page says so; for an **Ultimate ASI Loader**
  (ThirteenAG; 32-bit, exports `IsUltimateASILoader` and winmm's `timeGetTime`; the file's export table is read, nothing of it
  runs) the text `asi_note` adds that its plugins are off too, for any other DLL `off_note`.
- **No copy of the loader under another name.** The loader picks its role by its file name (any name it does not know: "This
  library isn't supported." and the game closes), and of the names it serves Jericho.exe imports `winmm.dll` before `dinput8.dll`;
  but Windows never loads a `bin\winmm.dll` for this game. Its compatibility shims for Jericho.exe (`apphelp.dll` with
  `AcLayers.dll` and `AcSpecfc.dll`, retail and large-address-aware exe alike) import WINMM and map the system's `winmm.dll` before
  the game's imports are resolved. Seen 2026-11-09: on the N100 (Windows 10 LTSC 19044) with Ultimate ASI Loader 10.0.2 and a test
  plugin as `bin\winmm.dll`, alone and with co-op, the game's modules showed `SYSTEM32\WINMM.dll`, no `bin\winmm.dll`, and the plugin
  never ran (as `bin\dinput8.dll` alone it did); on Windows 11 build 28000 the same order in a debugger's view of the loader
  (`lab\rel032\loadorder.py`: `AcLayers.dll`, `AcSpecfc.dll`, then `SysWOW64\winmm.dll` as module 38, before any import of the exe).
  A rel-032 build copied the loader to `bin\winmm.dll` + `bin\winmm.ini` (record lines `chain=`): never released; the installer
  removes such a copy while it still equals its source, the uninstaller still knows `chain=` lines. Other names the loader serves
  and the game loads later (`msacm32.dll`, `msvfw32.dll`: not preloaded by the shims) are an idea for a later release, only with a
  live check of the plugin loading.
- **A `dinput8.dll` another mod put over the co-op one after the install** (the player installed an ASI mod later): an update keeps it
  in `coop-backup` as the original (it replaces an older one there) and puts the co-op DLL back; the uninstaller leaves it in place.
  Up to 0.3.1 the update overwrote it without a copy and the uninstaller deleted it.
- **Other proxy DLLs and plugin folders** (`d3d9.dll` of SMOD's D9VK, DXVK or ReShade, `dsound.dll` + `dsound.ini` of IndirectSound,
  `version.dll`, `xinput1_3.dll`, a `winmm.dll`, `bin\scripts`, `bin\plugins`): not in the payload, never touched.

The DLL's side (native/iat_guard.c): Ultimate ASI Loader (v10.0.2 `source/loader/startup/startup.cpp`, read on GitHub) patches the
exe's kernel32 import slots of about 30 functions in its DllMain, `GetCommandLineA` among them, records the value it saw and writes it
back at the exe's first such call (the C runtime's start), before the C runtime reads the command line. A loader that Windows
initialises before the mod's DLL would take the `-InitLuaLine` boot line away. The boot hook now also points the exe's own call of
`GetCommandLineA` at the mod's hook when the slot was patched before (only then); the log says `boot: GetCommandLineA was hooked by
<dll> before the mod ...`. For Jericho no such loader name is known in practice (as `bin\winmm.dll` it is never loaded, see above), so
this is a guard, shown offline only: `sh native/tests/ual_test.sh` (a stand-in loader written from that source as `winmm.dll`, a
stand-in exe importing WINMM before DINPUT8 like `Jericho.exe` but without the shims, a model DLL and the real build;
`OLD_DLL=<an earlier dinput8.dll>` shows that one losing the boot line).

Live (2026-11-09, N100, Russian retail copy, `lab\rel032\fin.sh` + `smoke.sh`, work\runs\rel032fin-20261109-105038 and
rel032smoke-20261109-111213): the clean copy, the loader alone as `dinput8.dll` (plugin note written, the loader and the plugin in
the modules) and as `winmm.dll` (not loaded); the installer over the loader as `dinput8.dll` (co-op boots to the menu, the loader in
`coop-backup`, the result text; uninstall: 0 differences beyond the game's own `log.html` / `logAI.html`) and over it as
`winmm.dll` (co-op boots, `winmm.dll` untouched, uninstall 0 differences).

## Tests

`powershell -NoProfile -ExecutionPolicy Bypass -File tests\test_installer.ps1 [-Zip <release zip>] [-OldZip <release zip>] [-Keep]`
(Windows PowerShell 5.1; everything under `%TEMP%`, stand-in game folders, made-up PE files that are only read; about 2 minutes).
It packages this tree (`tools\package.ps1 -Dist <temp>`) unless `-Zip` is given and checks: the zip's entry names use `/`; an ASI
loader as `bin\dinput8.dll` next to `d3d9` / `dsound` (+ini) / `version` / `xinput1_3` proxies and plugin folders (backup, no copy
under another name, the record, the loader's result text, every other file unchanged, reinstall + update keep it all once,
uninstall byte for byte); a `chain=` copy of an unreleased rel-032 build removed by the next install, one the player changed left;
the note for each kind of foreign DLL (a loader next to a foreign `winmm.dll` or without `dinput8.ini`: the loader's note; a 64-bit
loader, another mod's DLL, a DLL that only names the loader: the general one); no `dinput8.dll` at all; another mod's DLL put over
the co-op one, then uninstall / update / update + uninstall, also over an older loader; with `-OldZip` that release over a loader,
updated by this tree's installer; the new texts in six languages, translated; the longest result text fits its page (measured,
no window) and Fit-Result itself on controls of the page's geometry (none shown). 2026-11-09: this tree 56/56 with `-OldZip` 0.3.1.
The installer's WINDOW (the result page now gives a long text the progress bar's and the log's room, then a smaller font) needs a
person to look at it.

Lua tests (`lua/tests/*_mock_test.lua`, run from `lua\` with the workspace's `tools\lua\lua.exe`; `talk_mock_test.lua` takes the
path of the game's `teamtalk.lua` as its argument): 17 from 0.3.4 (`grenade_mock_test.lua` and `hud_mock_test.lua` are new), all must
print their ok line; `luac -p` of every module.

Live checks before a release (0.3.4 on): the lab's test windows are frameless 1280x720 windows on its test displays
(`JERICHO_WINFRAME=0` with `JERICHO_WINPOS` / `JERICHO_WINSIZE`, a lab-only switch of `native/display_hooks.c`, off unless set), with
the same game settings on both test PCs; the lab's own notes list the checks (two-PC campaign, split screen, story splits, the
installer and update rehearsals, the collector).

Version mixing: 0.3.6 adds the kinds `removed`, `nick` and `p2` (the pause page: the host removes a player, a client's nickname and split screen player 2) and the DLL calls `Net.CoopKey(-5 / -6)` (the pause page's device choice; a page on an older DLL shows no input rows); players of different versions never play together. Lua tests: 18 (`lang_mock_test.lua` asks for 31 text tables, 1855 texts). Version mixing: 0.3.5 adds the kinds `inlevel` (host to a peer that just connected to a running level), `lset` (the session settings for a late joiner) and `eheart` (Nanna's / Utu's heart state), and lets a menu client send the in-level `hello`; `docs/architecture.md`. Lua tests: 18 from 0.3.5 (`join_mock_test.lua` is new). Version mixing: 0.3.4 adds message fields (`hit` carries a reward kind, `skipvote` the voter) and kinds (`trk`, `pic`, `gr`, `grs`,
`grx`, `docs/architecture.md`); players of different versions never play together (the lobby's version check), so nothing old has to
understand them.

## Bug reports: Collect logs.bat

`package.ps1` puts the bug-report collector every co-op mod of the workspace shares into `files\coop\`:
`collect-logs.ps1` and `log-profiles\*.psd1` from `<workspace>\tools\log-collector` (the script and one profile per game, all
of them, so that `-All` also takes the other co-op mods found on a PC; `-LogCollector <folder>` for a clone placed elsewhere),
and `Collect logs.bat` (`collect-logs.ps1 -Mod jericho`). A double-click puts `jericho-coop-report-<date>-<time>.zip` on the
desktop: `report.txt` (mod version, SHA-256 of `bin\Jericho.exe`, SMOD's `bin\anselintegrationtestapp.exe` and the mod's
`bin\dinput8.dll`, install record summary, Windows and its UI language, graphics adapters and drivers, memory, CPU, display
modes), `logs\coop*.log` (from `Documents\Codemasters\Clive Barker's Jericho\Coop`), `logs\game\log.html` (the engine's log),
`coop\install.txt`, `install-log.txt`, `version.txt`, `launcher-log.txt`, `settings\display.txt`, `video.txt`,
`temp\jericho-coop-install.log`, and `files.txt` (names and sizes of `coop\` without Python, `bin\`, the game folder and the
Documents folder: the saves and F11 clips by name only). Cleaned out: user, computer and domain names, the profile, Documents
and game paths, any `<drive>:\Users\<x>`, the Steam persona name the log quotes (`name [..]`), Steam's account names, Steam IDs, public
IPv4 / IPv6 addresses (LAN kept), e-mails, MACs; nothing is uploaded. The uninstaller removes it with `coop\`. Tests: the
shared `tools\log-collector\tests\test-collect.ps1` (powershell.exe); before a release, once on a real install: double-click
`coop\Collect logs.bat`, open the zip.

## The setup exe (additional release asset)

`jericho-coop-setup-<version>.exe` is a single-file installer for players who do not want to unzip and run `Install Co-op.bat`.
It is an EXTRA asset: the zip stays the asset the launcher updates from (the launcher takes the first asset matching
`jericho-coop-*.zip`, and the exe's name does not match that pattern; keep it so), the zip's layout and the installer's
parameters are unchanged, and the exe's payload is the release zip byte for byte.

```
powershell -File tools\package.ps1 -Version <x.y.z> -Exe        # dist\jericho-coop-<version>.zip + dist\jericho-coop-setup-<version>.exe
```

`-Exe` calls `<workspace>\tools\mkinstaller\mkinstaller.ps1` (game independent: `-Zip -Out -Product -Version [-Description
-Icon | -Accent -TempPrefix -Installer]`; `-Mkinstaller <folder>` for a clone placed elsewhere; `-Dist <folder>` writes
somewhere other than `dist\`, handy for tests because `dist\` holds the published zips; give a full, not an 8.3 short, path).
It builds `tools\mkinstaller\stub.c` with the workspace's zig (`zig cc -target x86-windows-gnu -Os`, windows subsystem, no
console, system bcrypt/shell32 only), embeds the zip as RCDATA 1 and a small config as RCDATA 2 (product, temp prefix, the
installer's name, the zip's SHA-256), our own icon (`make_icon.ps1`: two players and an install arrow in the game's accent
colour, no game art), VERSIONINFO (product, description, versions, no company) and a manifest (asInvoker, DPI aware, supported
OS list, long paths). Right after the build it runs the exe with `--extract` and compares every unpacked file with the zip
(names, sizes, SHA-256).

What the exe does when a player runs it:

1. Checks its payload's SHA-256 (a mismatch: message box "damaged, download again").
2. Unpacks the zip (own inflate, CRC-32 of every file checked, entry names that could leave the folder refused) into a NEW
   folder `%TEMP%\jericho-coop-setup-<8 hex>` (never the current folder; a folder of an earlier killed run older than a day and
   holding the stub's marker file is removed first).
3. Starts `powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File <that folder>\coop-installer.ps1 <the
   command line the player gave, unchanged>` (no console window; the 64-bit PowerShell also from the 32-bit stub, through
   Sysnative), with `COOP_SETUP_DIR` = the folder the exe lies in and `COOP_SETUP_FLAG` = a file the installer writes as its
   first act (not in `-Quiet`). The installer reads them: the game is also looked
   for next to the exe, and a failed run whose flag never appeared makes the exe say "the installer window did not start
   (PowerShell blocked?)" with a pointer to the zip.
4. Waits, returns the installer's exit code (0 ok, 1 failed; a window the player closes is 0, as the launcher relies on), and
   deletes the folder (ten tries, an antivirus may hold a file for a moment; junctions are unlinked, never followed).

`-Quiet` keeps its console output: the exe joins the starter's console or hands the redirected std handles on. Every installer
option works as before: `-Game`, `-Uninstall`, `-Quiet`, `-Lang`, `-AutoClose`, `-NoShortcut`, `-ShortcutDir`.
Only the exe's own `--extract <folder>` is extra (unpack only, run nothing; for audits and tests). The installer still copies
`coop-installer.ps1` and writes `Uninstall Co-op.bat` into the game folder, so removal is the same with or without the exe.
Error boxes follow Windows' UI language in the 16 languages of the four co-op mods' texts together (from 0.3.3: English,
Russian, German, French, Spanish, Italian, Polish, Czech, Hungarian, Portuguese, Brazilian Portuguese, Dutch, Japanese, Korean,
Simplified and Traditional Chinese; `tools/mkinstaller` is the workspace's shared stub, copied here as it is).

Honest limits: the exe is NOT code-signed (no certificate), so SmartScreen will probably warn "Windows protected your PC" and
an antivirus may flag a self-extracting program that starts PowerShell; the README texts say so, offer the zip as the
alternative and `--extract` for a look inside. Nothing is done to avoid detection (no packer, no obfuscation, no
signature tricks): signing it later is the only real fix. The unpacked files do not carry the "downloaded from the Internet"
mark, which the zip's would after Explorer's Extract all; the installer is started with `-ExecutionPolicy Bypass` either way,
as `Install Co-op.bat` does. A machine whose policy forbids running scripts stops both ways. The stub's source is in the
workspace (`tools\mkinstaller`), not in this repository yet: publish it with the release if the exe is shipped.

Tests of the exe (workspace `games\jericho\lab\setup_exe_test.ps1 -Exe <exe>`): `--extract`, quiet install / reinstall / uninstall
through the exe on a copy of the clean game (`work\installs`), exit codes, odd paths, no `jericho-coop-setup-*` folder left in
`%TEMP%`; see `notes\installer-exe.md` in the workspace.

Testing an update without GitHub: serve a releases/latest-style JSON and the zip locally and run
`coop-launcher.ps1 -Feed http://127.0.0.1:<port>/latest.json -NoStart` (or set
`JERICHO_COOP_FEED` for a start through the shortcut). New shortcuts go to `-ShortcutDir <folder>`
in tests, never to the desktop. An update test should start from the previous published zip
installed with two shortcut folders (as a normal install's desktop and Start menu), so the
record looks like a player's; then check the record, that both shortcuts were refreshed, and
that uninstalling removes them. Before a release, also run every published version through the new installer
(`lab/oldversions_test.ps1`, plus `-Chain` and `-RemoveOld`): the folder must end equal to
the clean game after removal.

## Release log: 0.3.7

**0.3.7, PUBLISHED 2026-12-04** (v0.3.7, Latest, from main `5459071`: one squash commit of the branch `rel-037`, tree equal to the branch; noreply identity). Checks after publishing: the release is not a draft or pre-release, `releases/latest` is `v0.3.7`, both digests equal the local files (zip `d0ed3a6d...`, setup exe `ff6999d4...`); the published 0.3.6's own launcher updated a stand-in game through the REAL feed (`lab\rel035\selfupdate_realfeed.ps1 -RealFeed`): `installed 0.3.6, latest v0.3.7`, `checksum ok`, version 0.3.7, both shortcuts kept and refreshed, 10 of 10. (Prepared notes below.)**
Assets, with the SHA-256 the build gives: `jericho-coop-0.3.7.zip` `d0ed3a6d1679944b28a348bc1f1d062b7ce636d956afd37263f6a1609a6355d2`, `jericho-coop-setup-0.3.7.exe`
`ff6999d481891c4703fcee4a325713754af49f5847ba31fda5bc67067e06554a`; the DLL inside is `bin\dinput8.dll` `116acb0ac82f05e9cee7afca358eb9ff70904737acda7b655d9e74f54492e346`
(`native\` last changed in commit cb185c8; a rebuild differs by the build stamp, so the packaged DLL is the one to keep). Built by `lab\rel037\pkg037.sh jericho` from a clean clone of the branch
(zip: 88 entries, no `\` in names, `files\coop\version.txt` 0.3.7, the collector files equal the workspace's, privacy grep over the files and the exe: no hits, no binary tracked in the repo).

New in this release: a player who leaves is noticed at once. The game never told its peers it was leaving (a LAN partner waited for the ENet timeout, measured 109 s and 116 s, the body frozen); now
`Game.Exit` runs `Net.CoopClose` (`lua/coop_save.lua`) and the game window's WM_DESTROY leaves the session (`coop_net_leave_now` in `native/coop_net.c`, called from `background_wndproc` in
`native/display_hooks.c`: Steam bye + lobby left, ENet disconnect sent). 4-5 s afterwards, either side leaving, LAN and Steam. A first try from DLL_PROCESS_DETACH did not work (the packet never left
at that point) and was dropped. Audited against the Revelations findings (exit-time net thread race: none, the game never calls `SteamAPI_Shutdown` and ExitProcess stops the net thread first; the partner's
aim pitch is the entity's `ViewAng.x`, device independent; scripted walks of human bodies are hooked since 0.2.2) and one real gap found and left (a documented limit): the engine drives the low-health
screen effect from player 2's body only (`RT_LifeDamageValue`, clamp((50 - life) / 10, 0, 1)), so in split screen player 1 low shows nothing and player 2 low covers both halves; writing the value per
camera slot had no effect (the filter runs on the whole composite after the HUD pass), a per-half version needs `split.c` work.

Checks before publishing: see `notes/releases/relnotes-037.md` (the list shipped with the release) and `notes/release-037-prep.md`. Package tests (hidden desktop, main PC, Windows PowerShell):
installer test 56/56 (published 0.3.6 as `-OldZip`), setup exe test 0 failures, every published version 0.1.0 / 0.2.2 / 0.2.9 / 0.3.4 / 0.3.6 updated and removed (folder ends as the clean game),
chain 0.2.9 -> 0.3.4 -> 0.3.6 -> 0.3.7, `-RemoveOld` 0.3.6, self-update 0.3.6 -> 0.3.7 through a local feed 10/10, 19 Lua tests, texts test 1219/1219, loader test 13/13. Two test PCs (package DLL on
both): exits on the final build (client 4 s, host 5 s, Steam pair 4 s, no access violation), the whole campaign Alk_Desert -> Sum_End in two parts (client followed all 33 levels, no crash file, no error line; level-start position error transients the same as the 0.3.6 control). N100: the package installed from the setup exe into a fresh copy of the game, the DLL and all 34 Lua files equal the zip's, label, pause page with the version, both layouts, keyboard + mouse
with one gamepad (real keys).

## Release log: 0.3.6

**0.3.6, prepared 2026-11-26 from branch `pause-menu` (NOT published at the time of writing: the commands are in `notes/release-036-prep.md` of the workspace).**
Assets, with the SHA-256 the build gives: `jericho-coop-0.3.6.zip` `15a2f8ab1f93a68a9412924babd19cf7acb250bd2f2a0a95f3348f5efa9c1539`, `jericho-coop-setup-0.3.6.exe`
`66f8e84db3978588ce20253343accde1d2b26268d7cdcafef240e173b25ac295`; the DLL inside is `bin\dinput8.dll` `171392d28266e3fac71613e4b3aa7ed977e0188efcf03f01c34db0d9183303ed`
(`native\` last changed in commit 3afd599). Built by `lab\rel036\pkg036.sh jericho` from a clean clone of the branch (zip: 88 entries, no `\` in names, `unzip -t` clean,
`files\coop\version.txt` 0.3.6, the collector files equal the workspace's, privacy grep over the files and the exe: no hits).

New in this release: the Co-op page in the pause menu (`coop_pause.lua`: players and ping, the version line, Player 2 on / off, input device rows,
host: Remove player and rules, nickname; messages `removed`, `nick`, `p2`), keyboard + mouse with one gamepad chosen per player (`Net.CoopKey(-5, -6)`), the mod's
name / version / link from one place (`Coop.NAME`, `Coop.VERSION`, `Coop.URL`) at the game's start and on the page, and the side by side split screen layout
(`split.c` modes 3 and 4, the Video screen's and the pause page's "Split layout" row); six languages. Fix found while testing: the host's close of a removed peer
came in the same moment as the `removed` message and dropped it (now 0.7 s later).

Checks before publishing: see `notes/releases/relnotes-036.md` (the list shipped with the release) and `notes/release-036-prep.md`. Package tests (hidden desktop, main PC):
installer test 56/56 (with the published 0.3.5 as `-OldZip`), setup exe test (0 failures), every published version 0.1.0 / 0.2.2 / 0.2.9 / 0.3.4 / 0.3.5 updated and removed
(folder ends as the clean game), chain 0.2.9 -> 0.3.4 -> 0.3.5 -> 0.3.6, `-RemoveOld` 0.3.5, self-update 0.3.5 -> 0.3.6 through a local feed 10/10, collector test 114/114,
texts test 1219/1219, 18 Lua tests. N100: the package installed from the setup exe into a fresh copy of the game, the DLL and every Lua file equal the zip's, label,
pause page, both layouts, keyboard + mouse with one gamepad (real keys).

**Published 2026-12-01** (v0.3.6, Latest, from main `46f5e88`; the zip and the setup exe were built from the same sources, only README.md differs after them). Checks after publishing: the release is not a draft or pre-release, `releases/latest` is `v0.3.6`, both digests equal the local files (zip `15a2f8ab...`, setup exe `66f8e84d...`); the
published 0.3.5's own launcher updated a stand-in game through the REAL feed (`lab\rel035\selfupdate_realfeed.ps1 -RealFeed`, hidden desktop): `installed 0.3.5,
latest v0.3.6`, `checksum ok`, installer exit 0, version 0.3.6, both shortcuts kept and refreshed, a second start downloads nothing, uninstall restores the stand-in (10 of 10). A 2560x1080 pass on a test PC (both layouts, pause page, scenes) is in the release notes.

## Release log: 0.3.5

**0.3.5, published 2026-11-18 from `main` 9269974** (tag `v0.3.5`, full release, Latest). Assets, with the SHA-256 GitHub shows for them:
`jericho-coop-0.3.5.zip` `b3a321f1...` and `jericho-coop-setup-0.3.5.exe` `3b756b0b...`; the DLL inside is the one of 0.3.4
(`bin\dinput8.dll` `b14018eb...`, `native\` untouched since 0.3.4's commit 6013f61).

New in this release: joining a running level from the menu (messages `inlevel`, `lset`, a menu client's `hello`, `sv` and the dead-enemy list
in the catch-up) and the heart state of Nanna and Utu sent to clients (`eheart`); see `docs/architecture.md`.

Checks before publishing (two test PCs, release build): a real menu client joining a level the host had played for a while (same living
enemies and world digest on both PCs), Nanna / Utu with a client's damage on the exposed hearts, the skip vote with real input, split screen,
the whole 33-level campaign in two runs, the Co-op menus in Russian and English; Lua tests 18, texts test 1219, installer test 56, loader test 13,
collector test 114, setup exe test, every published version 0.1.0 / 0.2.2 / 0.2.9 / 0.3.4 updated and removed, the chain and `-RemoveOld`, the
update through a local feed 10/10. Not seen again in this release's lab runs (same on the 0.3.4 build, no code touched): a client-held QTE
scene and a client's melee kill credit.

Checks after publishing: the release is not a draft or pre-release, `releases/latest` is `v0.3.5`, both digests equal the local files; the
published 0.3.4's own launcher updated a stand-in game through the REAL feed (no `-Feed`, a hidden desktop, nothing on the owner's
screens): `installed 0.3.4, latest v0.3.5`, `checksum ok B3A321F1...`, installer exit 0, version 0.3.5, both shortcuts kept and refreshed,
the installed collector answers in Russian, a second start installs nothing, the uninstall leaves the stand-in as it was (10/10;
`lab\rel035\selfupdate_realfeed.ps1` = `lab\rel033\selfupdate_hidden.ps1` with `-RealFeed`).
