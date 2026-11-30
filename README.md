# Guild Weekly Report

Elder Scrolls Online add-ons for trading guild leaders. They collect weekly statistics for your guild and turn them into a ready-to-post guild message.

> **AI disclosure:** Large parts of the code were written with the help of an AI coding assistant (Claude by Anthropic).

This repository contains two add-ons, which are published separately on ESOUI:

| Folder | Type | Purpose |
| --- | --- | --- |
| [`LibGuildWeekStats`](LibGuildWeekStats) | Library | Collects and analyzes the data (no UI). Other add-ons can use it. |
| [`GuildWeeklyReport`](GuildWeeklyReport) | Add-on | Report window, message generator, trader bid overview and settings. |

## Features

- **Sales:** volume, number of sales, sellers and buyers, top sellers and top items, and a comparison with last week.
- **Sales by item type:** weapons, armor, jewelry, consumables, materials and so on, with sub categories. The categories follow the game's inventory filters.
- **Guild tax** and **gold donations**. You can exclude names, for example your own transfers.
- **Guild trader:** the trader of the week, what it cost and where it stands, plus the new trader for next week.
- **Trader bids:** every bid per trader and per week, and which bids won, were outbid or were not evaluated.
- **Guild bank value:** the total value of all items in the guild bank. It is calculated automatically when you open the bank.
- **Message generator:** templates with placeholders for the message of the day and a short guild chat version. Drafts are kept per week.
- Available in **English**, **German** and **French**.

## Requirements

**LibGuildWeekStats**
- Required: LibHistoire, LibAsync
- Optional: Master Merchant (prices), Tamriel Trade Centre (price fallback), AwesomeGuildStore (trader locations), LibDebugLogger

**GuildWeeklyReport**
- Required: LibGuildWeekStats, LibAddonMenu-2.0

All of them are available on [ESOUI](https://www.esoui.com/) and through Minion.

## Usage

| Command | Action |
| --- | --- |
| `/gwr` | Open or close the report window |
| `/gwr bids` | Open the trader bid overview |
| `/gwr status` | Show the data collection status per guild |
| `/gwr location <text>` | Set the location of the current trader manually |
| `/gwr bank` | Value the open guild bank now |
| `/gwr reset` | Discard and re-read the data of the selected guild |
| `/gwrsettings` | Open the settings |

The German aliases `/wochenbericht`, `/gwr gebote` and `/gwr ort` also work. Both windows can be bound to keys under *Controls → Guild Weekly Report*.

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

All texts are in [`GuildWeeklyReport/lang`](GuildWeeklyReport/lang). `en.lua` is always loaded and defines every key. Other languages (`de.lua`, ...) only override the keys they translate. To add a language, copy `de.lua` to `<code>.lua` (for example `fr.lua`) and translate the values.

### Releases

```powershell
.\tools\build-release.ps1
```

This creates one zip per add-on in `dist/` (for example `GuildWeeklyReport-1.0.0.zip`). Each zip contains just the add-on folder, which is what ESOUI expects. The version is read from the `## Version:` line of each manifest. Before a release:

1. Bump `## Version:` and `## AddOnVersion:` in the manifest. Also bump `GWR.version` in `Main.lua` or `lib.version` in `Core.lua`.
2. Update `## APIVersion:` to the current game API version (`/script d(GetAPIVersion())`). Only the first two numbers are read.
3. Check the `## AddOnVersion:` of every required library in its manifest and raise the `>=` numbers in `## DependsOn:` if needed.
4. Add an entry to [CHANGELOG.md](CHANGELOG.md). On ESOUI, changes go into the *Changelog* tab, not the description.

The ESOUI description texts (BBCode, with the AI disclosure, dependencies and credits at the top) are in [`docs/esoui`](docs/esoui). They follow the [ESOUI addon guidelines](https://www.esoui.com/forums/showthread.php?t=9865).

## License

[MIT](LICENSE)

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
