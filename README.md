# Guild Weekly Report

**English** | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md)

Elder Scrolls Online add-ons for trading guild leaders. They collect weekly statistics for your guild and turn them into a ready-to-post guild message.

> **AI disclosure:** Large parts of the code were written with the help of an AI coding assistant (Claude by Anthropic).

![The weekly report window with sales, top sellers, top items and the generated guild message](docs/images/weekly_report.png)

This repository contains two add-ons, which are published separately on ESOUI:

| Folder | Type | Purpose |
| --- | --- | --- |
| [`LibGuildWeekStats`](LibGuildWeekStats) | Library | Collects and analyzes the data (no UI). Other add-ons can use it. |
| [`GuildWeeklyReport`](GuildWeeklyReport) | Add-on | Report window, message generator, trader bid overview and settings. |

## What it is for

1. **Write the weekly guild message in seconds.** Right after the trader flip, the message for last week is already drafted: where the new trader stands, what it cost, how much the guild made last week and how much gold was donated to the guild bank. The text comes from a template you can edit, and you post it as the message of the day or in guild chat. For Discord, the **Discord** button turns the message into Discord Markdown to copy and paste.
2. **Keep track of trader bids.** Bids in ESO are hidden and prices differ hugely between traders and locations. The only way to estimate what a trader costs is to remember your own winning and losing bids. The add-on records every bid per trader and per week, and shows which bids won, were outbid or were not evaluated. The bid history is kept permanently (LibHistoire only caches the guild history for a limited time) and can be exported as CSV. When you bid on a trader, a panel below the game's bid dialog shows your last bid on this trader and whether it won.
3. **Statistics for the guild master.** Top sellers and top items, sales by item type (weapons, armor, jewelry, consumables, materials, ... with sub categories), the total value of the guild bank, guild tax, donations and withdrawals.

Available in **English**, **German**, **French**, **Spanish** and **Russian**.

## Requirements

**LibGuildWeekStats**
- Required: LibHistoire, LibAsync
- Optional: Master Merchant (prices), Tamriel Trade Centre (price fallback), AwesomeGuildStore (trader locations), LibDebugLogger

**GuildWeeklyReport**
- Required: LibGuildWeekStats, LibAddonMenu-2.0

All of them are available on [ESOUI](https://www.esoui.com/) and through Minion.

## Installation

**With Minion (recommended):** search for *Guild Weekly Report* and install it. Minion installs the required libraries as well.

**Manually:** copy the add-on folders into the game's `AddOns` folder.

1. Download the add-on: either the zips from ESOUI, or this repository via *Code → Download ZIP* on GitHub. Unpack it.
2. Copy the folders `GuildWeeklyReport` and `LibGuildWeekStats` into the `AddOns` folder:
   - Windows: `Documents\Elder Scrolls Online\live\AddOns` (with OneDrive often `OneDrive\Documents\Elder Scrolls Online\live\AddOns`)
   - macOS: `~/Documents/Elder Scrolls Online/live/AddOns`
   - For the test server (PTS), use `pts` instead of `live`.
3. Install the required libraries the same way: LibHistoire, LibAsync and LibAddonMenu-2.0 (all on ESOUI).
4. Start the game (or run `/reloadui`) and check under *Add-Ons* on the character selection screen that everything is enabled.

The folders must sit directly in `AddOns`, without an extra folder level in between:

```
AddOns/
├── GuildWeeklyReport/
│   └── GuildWeeklyReport.txt
├── LibGuildWeekStats/
│   └── LibGuildWeekStats.txt
├── LibHistoire/
├── LibAsync/
└── LibAddonMenu-2.0/
```

A GitHub download unpacks into `eso-guild-weekly-report-main/`. Copy only the two add-on folders out of it, not the whole folder.

## Usage

| Command | Action |
| --- | --- |
| `/gwr` | Open or close the report window |
| `/gwr bids` | Open the trader bid overview |
| `/gwr export` | Bid history of the selected guild as CSV to copy |
| `/gwr status` | Show the data collection status per guild |
| `/gwr location <text>` | Set the location of the current trader manually |
| `/gwr bank` | Value the open guild bank now |
| `/gwr reset` | Discard and re-read the data of the selected guild |
| `/gwrsettings` | Open the settings |

The German aliases `/wochenbericht`, `/gwr gebote`, `/gwr exportieren` and `/gwr ort` also work. Both windows can be bound to keys under *Controls → Guild Weekly Report*.

### How bids are evaluated

The game awards traders per guild like this:

1. The highest bid is evaluated first.
2. On a tie, the earlier bid wins.
3. As soon as one bid wins, all remaining bids are not evaluated.

All bids that did not win are refunded at the trader flip. The library matches these refunds to the bids to determine the winner. A bid marked "not evaluated" may or may not have been high enough; the game never tells.

## Development

The add-on folders in this repository are linked into the game's `AddOns` folder with directory junctions, so the game always loads the working copy:

```powershell
New-Item -ItemType Junction -Path "$env:USERPROFILE\Documents\Elder Scrolls Online\live\AddOns\LibGuildWeekStats" -Target "C:\Coding\eso-guild-weekly-report\LibGuildWeekStats"
New-Item -ItemType Junction -Path "$env:USERPROFILE\Documents\Elder Scrolls Online\live\AddOns\GuildWeeklyReport" -Target "C:\Coding\eso-guild-weekly-report\GuildWeeklyReport"
```

After a change, run `/reloadui` in the game.

### Translations

All texts are in [`GuildWeeklyReport/lang`](GuildWeeklyReport/lang). `en.lua` is always loaded and defines every key. Other languages (`de.lua`, `fr.lua`, `es.lua`, `ru.lua`) only override the keys they translate. To add a language, copy `de.lua` to `<code>.lua` (for example `jp.lua`) and translate the values.

### Releases

```powershell
.\tools\build-release.ps1
```

This creates one zip per add-on in `dist/` (for example `GuildWeeklyReport-1.2.0.zip`). Each zip contains just the add-on folder, which is what ESOUI expects. The version is read from the `## Version:` line of each manifest. Before a release:

1. Bump `## Version:` and `## AddOnVersion:` in the manifest. Also bump `GWR.version` in `Main.lua` or `lib.version` in `Core.lua`.
2. Update `## APIVersion:` to the current game API version (`/script d(GetAPIVersion())`). Only the first two numbers are read.
3. Check the `## AddOnVersion:` of every required library in its manifest and raise the `>=` numbers in `## DependsOn:` if needed.
4. Add an entry to [CHANGELOG.md](CHANGELOG.md). On ESOUI, changes go into the *Changelog* tab, not the description.

The ESOUI description texts (BBCode, with the AI disclosure, dependencies and credits at the top) are in [`docs/esoui`](docs/esoui). They follow the [ESOUI addon guidelines](https://www.esoui.com/forums/showthread.php?t=9865).

## License

[MIT](LICENSE)

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
