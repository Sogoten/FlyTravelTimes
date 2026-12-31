# Changelog

All notable changes to FlyTravelTimes will be documented in this file.

## [1.4.1] - 2026-12-31

### Changed
- WoW Forever: the daily addon note now mentions [WubEx](https://www.curseforge.com/wow/addons/wubex), a fork of Wuber, instead of LockSmithExpress.

---

## [1.4.0] - 2026-12-31

### Added
- Two new bar styles: **Liquid** (cyan with a spiral pattern) and **Liquid Fire** (yellow, orange and red), with a golden frame, bubbles, particles and a glass reflection.
- Ten more liquid styles on the same design, each with its own colour and pattern: **Gold, Violet, Bubblegum, Ocean, Emerald, Ruby, Sapphire, Magenta, Lime** and **Rose**.
- **Christmas** bar style: candy cane liquid, red frame with a snow cap and falling flakes. Santa's sleigh flies ahead of the liquid with galloping reindeer, then takes off and fades out.

### Changed
- **Dragon Ball** style is now a Super Saiyan energy bar with its own artwork:
  - Metallic gold frame and dark recessed track.
  - Molten gold/orange liquid that follows the flight progress exactly.
  - Four-frame flame aura around the whole bar, with a smooth crossfade, independent of progress.
  - Electric discharges, glowing motes and rising embers.
- WoW Forever: once every 24 hours, the first flight also mentions our new addon [LockSmithExpress](https://www.curseforge.com/wow/addons/locksmithexpress) in chat. Turning off flight time messages (`/ftt estimate`) hides it too.
- The style picker now lists Classic first, then the liquid styles, Dragon Ball and Christmas.

### Removed
- Neon, Minimalist, Glowing, Glass, Retro, Cyberpunk, Fantasy and Modern styles. If you had one of them selected, the bar switches to Classic.

---

## [1.3.2] - 2026-12-26

### Added
- `/ftt learned` - shows your learned flight times in a window you can copy.

### Fixed
- The statistics window now grows with its content instead of overlapping the Reset button.

### Languages
- Translated the remaining `/ftt` help lines.

### Data (WoW Forever, Horde)
- Camp Mojache → Marshal's Refuge: 304s
- Undercity → Kargath: 336s
- Undercity → Thorium Point: 391s
- Hammerfall → Rog'mar: 326s

---

## [1.3.1] - 2026-12-18

### Added
- 🌍 **Statistics and minimap button translated** into German, French, Spanish (EU and Latin America), Russian, Simplified and Traditional Chinese, Italian, Korean and Portuguese (Brazil).
- 📟 **Broker support** - FlyTravelTimes now shows up in Titan Panel, ChocolateBar, Bazooka and other LibDataBroker displays (flight count as text, statistics in the tooltip, left-click for the statistics window, right-click for options). Nothing is bundled: it appears when one of those addons is installed.

---

## [1.3.0] - 2026-12-18

### Added
- 📊 **Flight statistics** - Every completed flight is recorded: flights taken, total time in the air, average and longest flight, and your most flown routes. Open with `/ftt stats` or left-click the minimap button.
- 🗺️ **Minimap button** - Hover for a quick stats summary, left-click for the statistics window, right-click for the options panel, drag to move it around the minimap. Hide or show it with `/ftt minimap`.

### Notes
- Statistics start counting from this version. Partial legs of multi-stop flights are not counted.

---

## [1.2.5] - 2026-12-11

### Added
- ⏱️ **Better estimates (WoW Forever)** - A route with no measured time is now the sum of the measured times of its legs, following the stops your character actually flies through. Still shown with `~`; the old length-based estimate is used only if a leg is unknown.

### Languages
- Added Italian interface translation (flight point names in Italian are not included).
- Added Korean and Portuguese (Brazil) interface translations.
- Translated the remaining lock / font size messages.
- Fixed: Korean and Chinese clients now use the client font, so their text displays.
- Removed Greek, as WoW has no Greek client.

### Data
- Morgan's Vigil → Farholde Keep: 132s (Alliance).

---

## [1.2.4] - 2026-12-10

### Added
- 🌍 **WoW Forever flight point names in 9 languages** - German, French, Spanish (EU and Latin America), Russian, Korean, Portuguese, Simplified and Traditional Chinese, for both factions.
- ⏱️ **Estimated times for unmeasured routes (WoW Forever)** - Shown with `~`, based on the length of the flight path. Your own measured time replaces it after the first flight.

### Fixed
- Chinese clients: node names with a full-width comma are now handled.

---

## [1.2.3] - 2026-12-09

### Added
- 🌍 **`/ftt scan`** - Help translate the addon! Open a flight master and type `/ftt scan` (or `/ftt scan auto` and just visit flight masters). The addon records the node names of your client language together with their map position (and node ID on Retail), which is the same in every language.
  - `/ftt scan` - scan the open flight map
  - `/ftt scan auto` - toggle automatic scanning whenever a flight map opens
  - `/ftt scan export` - open a window with everything collected, ready to copy into a CurseForge comment or GitHub issue
  - `/ftt scan clear` - delete the collected data
- Clients whose language is not supported yet now get a one-time hint pointing to `/ftt scan` when a route cannot be found.

### Technical
- New `Scan.lua`. Scans are stored per game version / faction / language in `FlyTravelTimesDB.scans`.
- New `tools/merge_scan.py` (dev tool, not part of the addon): pairs a scan from an English client with a scan from a localized client by node ID / map position and prints ready-made `LocaleNodeNames.lua` entries. Anything it cannot pair safely is reported instead of guessed.

---

## [1.2.2] - 2026-12-08

### Added
- 🎨 **Bar texture and font pickers** - New "Bar texture" and "Font" buttons in the options panel open a scrollable list. If you have LibSharedMedia-3.0 (almost every addon pack ships it, e.g. SharedMedia) all your textures and fonts show up; without it a small built-in list is used. Includes a "Default (client)" font for Russian and Chinese clients. If a saved texture/font pack is uninstalled the addon falls back to the default automatically.
- 🌫️ **Fade animation** - The bar now fades in when the flight starts and fades out when you land. Toggle in the options panel or with `/ftt fade`.
- 🕒 **Time format option** - Choose between `1:45`, `1m 45s` and `105s`. Click the button in the options panel or use `/ftt timeformat [colon|words|seconds]` (without argument it cycles). Applies to the bar, chat messages and the taxi map tooltip.
- New texts localized in all 8 languages.

### Technical
- New `Media.lua`; `LibSharedMedia-3.0` is an optional dependency (`## OptionalDeps`), nothing is embedded.
- Texture/font are re-applied on `PLAYER_LOGIN` so media registered by other addons is always available.

---

## [1.2.1] - 2026-12-07

### Added
- 🔔 **Landing alert** - Plays a sound, flashes the game icon in the taskbar and prints a chat line a few seconds before you land. Perfect if you alt-tab during long flights. Configurable (3-30 seconds before landing) in the options panel; `/ftt alert` toggles it. Flights shorter than the alert window are skipped.
- 🕒 **Arrival time** - Optional "Arrives 21:34" (local clock time) on the progress bar.
- **Percentage toggle** - The percentage on the bar can now be hidden.
- Options panel: new checkboxes (landing alert, show percentage, show arrival time), an alert seconds slider and a "Test alert" button. Panel now uses a two-column layout.
- All new texts localized in all 8 languages.
- 🌲 **WoW Forever: Riverglades flight paths** - Added `Rog'mar, Riverglades` (Horde) and `Farholde Keep, Riverglades` (Alliance) with flight times to and from the Classic network (including Rog'mar > The Sepulcher, timed in game), so these routes show on the first flight and in the taxi map tooltip.
- 🌲 **WoW Forever flight times** - New `FlightDataForever.lua` with WoW Forever flight times (about 925 routes for both factions). On Forever these are used first, the old data stays as fallback. This also adds the new Mount Hyjal nodes (Summit of Eternity, Tainted Foothills) and corrects Forever-specific times (e.g. The Sepulcher <> Tarren Mill).
- 📏 **Live measurement always wins** - Every flight is measured. If the real time differs from the database by more than 2 seconds, the measured time is saved and used from then on (there is no ratio limit anymore, so even big database errors get corrected). If it matches the database, nothing is stored and a previously saved different value is dropped.
- 🐛 **Smarter flight time learning** - Flights that end at an intermediate stop (different zone than the chosen destination) are no longer saved as learned times, so partial legs can't override the correct time.
- 🔔 **Update notice** - FlyTravelTimes users in your guild, party or raid tell each other their version. If someone has a newer one you get a one-time chat message "Version X is available (you have Y). Update on CurseForge." Localized in all 8 languages.

---

## [1.2.0] - 2026-12-05

### Added
- ⚙️ **Options panel** - New settings panel under Options > AddOns (`/ftt config`). No more slash commands or `/run` hacks:
  - Checkboxes: enable addon, flight time in chat, lock bar position
  - **Live sliders** for bar width, bar height and font size (no `/reload` needed)
  - Style picker with all 10 bar styles
  - Buttons: preview bar, reset position, clear learned times
  - A demo bar is shown while the panel is open so every change is visible instantly
  - Fully localized in all 8 languages
- `/ftt config` (also `/ftt options`) opens the panel.

### Fixed
- Saved bar size is now applied on login (the spark height was only correct after a resize).

---

## [1.1.11] - 2026-11-28

### Added
- 🇫🇷 **French (frFR) Alliance flight nodes** - Added the Alliance nodes of Classic (Stormwind, Sentinel Hill, Lakeshire, Ironforge, Menethil Harbor, Thelsamar, Darkshire, Southshore, Refuge Pointe, Aerie Peak, Nethergarde Keep, Chillwind Camp, Morgan's Vigil, Auberdine) plus `Ratchet, les Tarides`. French Alliance players now get the flight time from the first flight instead of having to wait for it to be measured.

---

## [1.1.10] - 2026-11-26

### Fixed
- 🐛 **Timer stopped too early on some routes** - The bar used to disappear the moment the estimate ran out, even if the flight was still going on. It now stays at `0:00` (100%) until you actually land.
- 🐛 **Routes that are not symmetric** (e.g. A > B takes 3:12 but B > A takes ~20s longer) - The reverse-direction lookup reused the other direction's time. Flight times are now measured on every flight and stored **per direction**; the measured time is used from the next flight on and takes priority over the built-in database.

### Added
- 🧹 `/ftt resettimes` - Clears all measured flight times (back to the built-in database). Localized in all 8 languages.

### Changed
- The "Learned flight time" chat message now only appears for new routes or when the measured time differs by 3 seconds or more from the stored value.
- Interrupted flights are ignored when measuring (shorter than 10s, or below 50% / above 200% of the expected time).

---

## [1.1.9] - 2026-11-07

### Changed
- 📦 **Single TOC file** - Replaced the 7 per-version TOC files (`_Camelot`, `_Cata`, `_Mop`, `_TBC`, `_Vanilla`, `_Wrath`) with one `FlyTravelTimes.toc` listing all supported Interface versions: `120105, 50504, 20506, 16001, 11509` (Retail, MoP Classic, TBC Anniversary, WoW Forever, Classic Era).
- 🔧 Updated Interface numbers to the current client builds.

---

## [1.1.8] - 2026-11-05

### Added
- 🏰 **WoW Forever support** - Added `FlyTravelTimes_Camelot.toc` (Interface 16001, patch 1.60.1). Uses the Classic flight database.

### Fixed
- 🐛 SavedVariables now merge missing default keys into existing databases (`fontSize`, `barLocked`, `barStyle`, ...).
- 🔧 Replaced the global `TakeTaxiNode` override with `hooksecurefunc` to avoid taint.
- 🔧 `GetGameVersion()` now explicitly detects the Forever client (Interface 16xxx).
- 🧠 **Learned flight times** - Routes missing from the database (e.g. new WoW Forever nodes) are now timed on the first flight and saved in `FlyTravelTimesDB.learned`; from then on they show the bar and tooltip time like any other route. Message localized in all 8 languages.
- 🔧 Added node alias for Moonglade (Forever returns `Moonglade`, database uses `Nighthaven, Moonglade`).

---

## [1.1.7] - 2026-06-29

### Added
- 🌍 **German & French flight node support** - Added `LocaleNodeNames.lua` with mappings for German (deDE) and French (frFR) flight node names → English. Players on non-English clients no longer see "Flight path not in database" errors.
  - **Note: this initial release covers TBC Horde nodes only.** Support for other versions (Vanilla, WotLK, Cata) and Alliance will be added in future updates.
  - 53 German (deDE) TBC Horde nodes mapped
  - 53 French (frFR) TBC Horde nodes mapped

---

## [1.1.6] - 2026-05-22

### Changed
- 💬 **Improved chat message format** - The automatic flight notification now shows only the estimated flight time (e.g. `FlyTravelTimes: Estimated flight time: 6:57`), keeping it clean and simple.
- 📢 **Shift + Left Click to share ETA** - Clicking the progress bar while holding Shift now inserts a shareable message into your active chat box: `[FlyTravelTimes] <Orgrimmar > Gadgetzan>  ETA: 6:57`. Works with any chat channel (Say, Party, Guild, etc.).

---

## [1.1.5] - 2026-05-15

### Added
- 🐼 **Mists of Pandaria Classic support** - Added `FlyTravelTimes_Mop.toc` for MoP Classic (patch 5.5.3).

### Fixed
- Fixed a crash (`attempt to index field 'text' (a nil value)`) caused by `ApplyFontSize` being called before the bar frame was fully initialized.
- Updated TOC interface versions for all Classic clients:
  - Burning Crusade Classic: `20504` → `20505` (patch 2.5.5)
  - Wrath of the Lich King Classic: `30403` → `30405` (patch 3.4.5)
  - Cataclysm Classic: `40400` → `40402` (patch 4.4.2)
  - WoW Classic Era: `11505` → `11508` (patch 1.15.8)

---

## [1.1.4] - 2026-05-09

### Added
- 🔒 **Bar lock command** - `/ftt lock` toggles the bar between locked and unlocked. When locked, the bar cannot be accidentally dragged to a new position. The lock state is saved across sessions.
- 🔤 **Font size control** - `/ftt fontsize <size>` sets the text size on the progress bar (valid range: 6–32). The route label scales proportionally. The chosen size is saved across sessions.

### New Commands
- `/ftt lock` - Lock/unlock the bar position
- `/ftt fontsize <6-32>` - Set the font size of bar text

---

## [1.1.3] - 2026-04-25

### Added
- 🌍 **Chinese language support** - Added Simplified Chinese (zhCN) and Traditional Chinese (zhTW) translations. The addon now supports 8 languages: English, German, French, Spanish, Russian, Simplified Chinese, Traditional Chinese, Greek.

### Improvements
- 🔧 Updated TOC interface version to `120005` (Midnight 12.0.5)

### Fixed
- 🐛 **Improved faction detection** - `UnitFactionGroup()` can return `"Neutral"` in rare cases (e.g. unaligned Pandaren). The addon now gracefully handles this instead of failing to find the flight path in the database.
- 🔧 **Better "not in database" error message** - Now shows the detected version, faction, and exact node names (e.g. `[CLASSIC/Horde]: Nighthaven, Moonglade -> Everlook, Winterspring`) to help diagnose missing routes more easily.

---

## [1.1.2] - 2026-03-28

### Fixed
- 🐛 **Fixed flight path lookup for BfA and other Retail zones** - Improved the flight data parser to correctly handle all node formats in the database. Previously, some nodes (e.g. "The Great Seal", "Port of Zandalar") were missing from the Retail lookup table due to single-line entries being skipped. All 390 Horde and 394 Alliance Retail nodes are now correctly loaded.

---

## [1.1.1] - 2026-03-27

### Fixed
- 🐛 **"Flight path not in database" error on Retail/Midnight** - Retail WoW returns taxi node names with a zone suffix (e.g. "Thrallmar, Hellfire Peninsula"). The lookup now automatically strips the suffix before searching the database, fixing flight time detection across all Retail zones.
- 🔧 Updated TOC interface version to `120001` (Midnight)

---

## [1.1.0] - 2026-03-22

### New Features
- ✨ **10 Customizable Bar Styles!**
  - Neon - Glowing cyberpunk style
  - Classic - Traditional WoW interface
  - Minimalist - Clean and simple
  - Dragon Ball - Golden energy like Super Saiyan
  - Glowing - Bright glowing effect
  - Glass - Transparent glass effect
  - Retro - Old-school pixel gaming
  - Cyberpunk - Purple and pink vibes
  - Fantasy - Magical arcane energy
  - Modern - Clean modern UI

### New Commands
- `/ftt style <n>` - Change bar style
- `/ftt style list` - Show all available styles

### Improvements
- Bar style preference is saved
- Each style has unique colors, glows, and effects
- Styles work across all WoW versions

---

## [1.0.0] - 2026-03-16

### Initial Release
- ✨ Flight timer progress bar with countdown
- ✨ Support for all WoW versions (Classic, TBC, WotLK, Cata, MoP, Retail/Midnight)
- ✨ Complete flight path database with 51,563+ routes
- ✨ Horde and Alliance faction support
- ✨ **Multi-language support** (English, German, French, Spanish, Russian, Greek)
- ✨ Movable and customizable UI
- ✨ Slash commands for easy configuration
- ✨ Automatic flight detection
- ✨ Real-time remaining time display
- ✨ Percentage progress indicator
- ✨ Animated spark effect on progress bar
- ✨ Position memory (saves your UI placement)
- ✨ Route label above progress bar
- ✨ Tooltip shows flight time on taxi map
