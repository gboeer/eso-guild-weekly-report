# Changelog

## 1.2.0 - 2026-12-08

- Bid history at the trader: when you bid on a guild trader, a panel below the game's bid dialog shows the selected guild's last bid on this trader with its result, the highest outbid bid and the price range it was won for (keyboard UI).
- LibGuildWeekStats: new `lib:GetTraderBidStats(guildId, kioskName)`; trader statistics include the last bid with a known result.

## 1.1.0 - 2026-12-01

First public release of LibGuildWeekStats and Guild Weekly Report.

- Weekly sales, guild tax, donations and withdrawals from the guild history (LibHistoire).
- Sales by item type, with sub categories.
- Trader of the week with cost and location, plus the newly won trader.
- Trader locations from AwesomeGuildStore, remembered per client language, or set by hand with `/gwr location <text>`.
- Trader bid overview by trader and by week, with won, outbid and not evaluated bids.
- Price information per trader from the bids with a known result: highest outbid bid and the price range the trader was won for.
- Permanent bid history, independent of the LibHistoire cache duration.
- CSV export of all recorded bids (`/gwr export` or the button in the bid window), with configurable delimiter.
- Discord export of the guild message as Markdown, split into pages of 2000 characters (Discord message limit).
- Guild bank value, calculated when the bank is opened (Master Merchant prices).
- Message of the day and guild chat generator based on templates.
- Key bindings for the report and bid windows.
- English, German, French, Spanish and Russian localization.
