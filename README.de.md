# Guild Weekly Report

[English](README.md) | **Deutsch** | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md)

Add-ons für Elder Scrolls Online für Leiter von Handelsgilden. Sie sammeln wöchentliche Statistiken eurer Gilde und machen daraus eine fertige Gildennachricht.

> **KI-Hinweis:** Große Teile des Codes wurden mit Hilfe eines KI-Programmierassistenten (Claude von Anthropic) geschrieben.

![Das Fenster mit dem Wochenbericht: Umsatz, Top-Verkäufer, Top-Artikel und die erzeugte Gildennachricht](docs/images/weekly_report.png)

Dieses Repository enthält zwei Add-ons, die auf ESOUI getrennt veröffentlicht werden:

| Ordner | Typ | Zweck |
| --- | --- | --- |
| [`LibGuildWeekStats`](LibGuildWeekStats) | Bibliothek | Sammelt und wertet die Daten aus (ohne Oberfläche). Andere Add-ons können sie nutzen. |
| [`GuildWeeklyReport`](GuildWeeklyReport) | Add-on | Berichtsfenster, Nachrichtengenerator, Übersicht der Händlergebote und Einstellungen. |

## Wofür es gedacht ist

1. **Die wöchentliche Gildennachricht in Sekunden schreiben.** Direkt nach dem Händlerwechsel ist die Nachricht für die letzte Woche schon vorbereitet: wo der neue Händler steht, was er gekostet hat, wie viel die Gilde letzte Woche eingenommen hat und wie viel Gold in die Gildenbank gespendet wurde. Der Text kommt aus einer Vorlage, die ihr frei anpassen könnt, und ihr veröffentlicht ihn als Nachricht des Tages oder im Gildenchat. Für Discord wandelt der Knopf **Discord** die Nachricht in Discord-Markdown zum Kopieren und Einfügen um.
2. **Den Überblick über die Händlergebote behalten.** Gebote sind in ESO verdeckt, und die Preise unterscheiden sich je nach Händler und Ort enorm. Die einzige Möglichkeit abzuschätzen, was ein Händler kostet, ist sich die eigenen erfolgreichen und überbotenen Gebote zu merken. Das Add-on zeichnet jedes Gebot pro Händler und Woche auf und zeigt, welche Gebote erfolgreich waren, überboten oder nicht ausgewertet wurden. Der Gebotsverlauf wird dauerhaft gespeichert (LibHistoire speichert den Gildenverlauf nur für begrenzte Zeit) und kann als CSV exportiert werden. Beim Bieten auf einen Händler zeigt ein Feld unter dem Bietfenster des Spiels euer letztes Gebot auf diesen Händler und ob es erfolgreich war.
3. **Statistiken für die Gildenleitung.** Top-Verkäufer und Top-Artikel, Verkäufe nach Gegenstandsart (Waffen, Rüstung, Schmuck, Verbrauchsgüter, Materialien, ... mit Unterkategorien), der Gesamtwert der Gildenbank, Gildensteuer, Spenden und Abhebungen.

Verfügbar auf **Englisch**, **Deutsch**, **Französisch**, **Spanisch** und **Russisch**.

## Voraussetzungen

**LibGuildWeekStats**
- Benötigt: LibHistoire, LibAsync
- Optional: Master Merchant (Preise), Tamriel Trade Centre (Ersatzpreise), AwesomeGuildStore (Händlerstandorte), LibDebugLogger

**GuildWeeklyReport**
- Benötigt: LibGuildWeekStats, LibAddonMenu-2.0

Alle gibt es auf [ESOUI](https://www.esoui.com/) und über Minion.

## Installation

**Mit Minion (empfohlen):** nach *Guild Weekly Report* suchen und installieren. Minion installiert die benötigten Bibliotheken gleich mit.

**Von Hand:** die Add-on-Ordner in den `AddOns`-Ordner des Spiels kopieren.

1. Das Add-on herunterladen: entweder die Zips von ESOUI, oder dieses Repository auf GitHub über *Code → Download ZIP*. Danach entpacken.
2. Die Ordner `GuildWeeklyReport` und `LibGuildWeekStats` in den `AddOns`-Ordner kopieren:
   - Windows: `Dokumente\Elder Scrolls Online\live\AddOns` (mit OneDrive oft `OneDrive\Dokumente\Elder Scrolls Online\live\AddOns`)
   - macOS: `~/Documents/Elder Scrolls Online/live/AddOns`
   - Für den Testserver (PTS) `pts` statt `live` verwenden.
3. Die benötigten Bibliotheken genauso installieren: LibHistoire, LibAsync und LibAddonMenu-2.0 (alle auf ESOUI).
4. Das Spiel starten (oder `/reloadui` ausführen) und in der Charakterauswahl unter *Erweiterungen* prüfen, dass alles aktiviert ist.

Die Ordner müssen direkt in `AddOns` liegen, ohne zusätzliche Ordnerebene dazwischen:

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

Ein GitHub-Download entpackt sich nach `eso-guild-weekly-report-main/`. Daraus nur die beiden Add-on-Ordner kopieren, nicht den ganzen Ordner.

## Benutzung

| Befehl | Aktion |
| --- | --- |
| `/gwr` | Berichtsfenster öffnen oder schließen |
| `/gwr bids` | Übersicht der Händlergebote öffnen |
| `/gwr export` | Gebotsverlauf der gewählten Gilde als CSV zum Kopieren |
| `/gwr status` | Status der Datensammlung pro Gilde anzeigen |
| `/gwr location <Text>` | Standort des aktuellen Händlers von Hand setzen |
| `/gwr bank` | Die geöffnete Gildenbank jetzt bewerten |
| `/gwr reset` | Daten der gewählten Gilde verwerfen und neu einlesen |
| `/gwrsettings` | Einstellungen öffnen |

Die deutschen Aliase `/wochenbericht`, `/gwr gebote`, `/gwr exportieren` und `/gwr ort` funktionieren ebenfalls. Beide Fenster lassen sich unter *Steuerung → Guild Weekly Report* auf Tasten legen.

### Wie Gebote ausgewertet werden

Das Spiel vergibt Händler pro Gilde so:

1. Das höchste Gebot wird zuerst ausgewertet.
2. Bei Gleichstand gewinnt das früher abgegebene Gebot.
3. Sobald ein Gebot erfolgreich ist, werden alle übrigen Gebote nicht mehr ausgewertet.

Alle Gebote, die nicht erfolgreich waren, werden beim Händlerwechsel erstattet. Die Bibliothek ordnet diese Erstattungen den Geboten zu und ermittelt so das erfolgreiche Gebot. Bei einem „nicht ausgewerteten“ Gebot ist unbekannt, ob es gereicht hätte; das Spiel verrät es nicht.

## Entwicklung

Die Add-on-Ordner dieses Repositorys werden per Verzeichnis-Junction in den `AddOns`-Ordner des Spiels verlinkt, damit das Spiel immer die Arbeitskopie lädt:

```powershell
New-Item -ItemType Junction -Path "$env:USERPROFILE\Documents\Elder Scrolls Online\live\AddOns\LibGuildWeekStats" -Target "C:\Coding\eso-guild-weekly-report\LibGuildWeekStats"
New-Item -ItemType Junction -Path "$env:USERPROFILE\Documents\Elder Scrolls Online\live\AddOns\GuildWeeklyReport" -Target "C:\Coding\eso-guild-weekly-report\GuildWeeklyReport"
```

Nach einer Änderung im Spiel `/reloadui` ausführen.

### Übersetzungen

Alle Texte liegen in [`GuildWeeklyReport/lang`](GuildWeeklyReport/lang). `en.lua` wird immer geladen und definiert jeden Schlüssel. Andere Sprachen (`de.lua`, `fr.lua`, `es.lua`, `ru.lua`) überschreiben nur die Schlüssel, die sie übersetzen. Für eine neue Sprache `de.lua` nach `<Code>.lua` kopieren (zum Beispiel `jp.lua`) und die Werte übersetzen.

### Releases

```powershell
.\tools\build-release.ps1
```

Das erstellt pro Add-on ein Zip in `dist/` (zum Beispiel `GuildWeeklyReport-1.1.0.zip`). Jedes Zip enthält nur den Add-on-Ordner, wie ESOUI es erwartet. Die Version wird aus der Zeile `## Version:` des jeweiligen Manifests gelesen. Vor einem Release:

1. `## Version:` und `## AddOnVersion:` im Manifest erhöhen, außerdem `GWR.version` in `Main.lua` bzw. `lib.version` in `Core.lua`.
2. `## APIVersion:` auf die aktuelle API-Version des Spiels setzen (`/script d(GetAPIVersion())`). Nur die ersten beiden Zahlen werden gelesen.
3. Die `## AddOnVersion:` jeder benötigten Bibliothek in deren Manifest prüfen und die `>=`-Zahlen in `## DependsOn:` bei Bedarf anheben.
4. Einen Eintrag in [CHANGELOG.md](CHANGELOG.md) ergänzen. Auf ESOUI gehören Änderungen in den Reiter *Changelog*, nicht in die Beschreibung.

Die Beschreibungstexte für ESOUI (BBCode, mit KI-Hinweis, Abhängigkeiten und Danksagungen oben) liegen in [`docs/esoui`](docs/esoui). Sie folgen den [ESOUI-Richtlinien für Add-ons](https://www.esoui.com/forums/showthread.php?t=9865).

## Lizenz

[MIT](LICENSE)

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
