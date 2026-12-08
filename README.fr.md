# Guild Weekly Report

[English](README.md) | [Deutsch](README.de.md) | **Français** | [Español](README.es.md) | [Русский](README.ru.md)

Add-ons pour Elder Scrolls Online destinés aux responsables de guildes marchandes. Ils collectent les statistiques hebdomadaires de votre guilde et en font un message de guilde prêt à publier.

> **Mention IA :** une grande partie du code a été écrite avec l'aide d'un assistant de programmation IA (Claude, d'Anthropic).

![La fenêtre du rapport hebdomadaire : ventes, meilleurs vendeurs, meilleurs objets et le message de guilde généré](docs/images/weekly_report.png)

Ce dépôt contient deux add-ons, publiés séparément sur ESOUI :

| Dossier | Type | Rôle |
| --- | --- | --- |
| [`LibGuildWeekStats`](LibGuildWeekStats) | Bibliothèque | Collecte et analyse les données (sans interface). D'autres add-ons peuvent l'utiliser. |
| [`GuildWeeklyReport`](GuildWeeklyReport) | Add-on | Fenêtre de rapport, générateur de message, aperçu des enchères de marchand et paramètres. |

## À quoi ça sert

1. **Rédiger le message hebdomadaire de la guilde en quelques secondes.** Juste après le changement de marchand, le message de la semaine écoulée est déjà prêt : où se trouve le nouveau marchand, ce qu'il a coûté, ce que la guilde a gagné la semaine dernière et combien d'or a été donné à la banque de guilde. Le texte provient d'un modèle que vous pouvez modifier librement, et vous le publiez comme message du jour ou dans le chat de guilde. Pour Discord, le bouton **Discord** convertit le message en Markdown Discord à copier-coller.
2. **Suivre les enchères de marchand.** Dans ESO, les enchères sont cachées et les prix varient énormément selon le marchand et le lieu. La seule façon d'estimer le prix d'un marchand est de garder en mémoire ses propres enchères remportées et surenchéries. L'add-on enregistre chaque enchère par marchand et par semaine, et indique lesquelles ont été remportées, surenchéries ou non évaluées. L'historique des enchères est conservé de façon permanente (LibHistoire ne garde l'historique de guilde que pour une durée limitée) et peut être exporté en CSV. Quand vous enchérissez sur un marchand, un encadré sous la fenêtre d'enchère du jeu affiche votre dernière enchère sur ce marchand et si elle a été remportée.
3. **Des statistiques pour le maître de guilde.** Meilleurs vendeurs et meilleurs objets, ventes par type d'objet (armes, armures, bijoux, consommables, matériaux, ... avec sous-catégories), valeur totale de la banque de guilde, taxe de guilde, dons et retraits.

Disponible en **anglais**, **allemand**, **français**, **espagnol** et **russe**.

## Prérequis

**LibGuildWeekStats**
- Requis : LibHistoire, LibAsync
- Optionnel : Master Merchant (prix), Tamriel Trade Centre (prix de secours), AwesomeGuildStore (emplacements des marchands), LibDebugLogger

**GuildWeeklyReport**
- Requis : LibGuildWeekStats, LibAddonMenu-2.0

Tous sont disponibles sur [ESOUI](https://www.esoui.com/) et via Minion.

## Installation

**Avec Minion (recommandé) :** recherchez *Guild Weekly Report* et installez-le. Minion installe aussi les bibliothèques requises.

**À la main :** copiez les dossiers de l'add-on dans le dossier `AddOns` du jeu.

1. Téléchargez l'add-on : soit les zips sur ESOUI, soit ce dépôt via *Code → Download ZIP* sur GitHub. Décompressez-le.
2. Copiez les dossiers `GuildWeeklyReport` et `LibGuildWeekStats` dans le dossier `AddOns` :
   - Windows : `Documents\Elder Scrolls Online\live\AddOns` (avec OneDrive souvent `OneDrive\Documents\Elder Scrolls Online\live\AddOns`)
   - macOS : `~/Documents/Elder Scrolls Online/live/AddOns`
   - Pour le serveur de test (PTS), utilisez `pts` au lieu de `live`.
3. Installez de la même façon les bibliothèques requises : LibHistoire, LibAsync et LibAddonMenu-2.0 (toutes sur ESOUI).
4. Lancez le jeu (ou exécutez `/reloadui`) et vérifiez sous *Extensions*, dans l'écran de sélection du personnage, que tout est activé.

Les dossiers doivent se trouver directement dans `AddOns`, sans niveau de dossier supplémentaire :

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

Un téléchargement GitHub se décompresse dans `eso-guild-weekly-report-main/`. N'en copiez que les deux dossiers d'add-on, pas le dossier entier.

## Utilisation

| Commande | Action |
| --- | --- |
| `/gwr` | Ouvrir ou fermer la fenêtre de rapport |
| `/gwr bids` | Ouvrir l'aperçu des enchères de marchand |
| `/gwr export` | Historique des enchères de la guilde sélectionnée en CSV à copier |
| `/gwr status` | Afficher l'état de la collecte des données par guilde |
| `/gwr location <texte>` | Définir manuellement l'emplacement du marchand actuel |
| `/gwr bank` | Évaluer maintenant la banque de guilde ouverte |
| `/gwr reset` | Effacer les données de la guilde sélectionnée et les relire |
| `/gwrsettings` | Ouvrir les paramètres |

Les deux fenêtres peuvent être associées à des touches dans *Commandes → Guild Weekly Report*.

### Comment les enchères sont évaluées

Le jeu attribue les marchands à chaque guilde ainsi :

1. L'enchère la plus haute est évaluée en premier.
2. En cas d'égalité, l'enchère la plus ancienne l'emporte.
3. Dès qu'une enchère est remportée, les enchères restantes ne sont plus évaluées.

Toutes les enchères non remportées sont remboursées au changement de marchand. La bibliothèque associe ces remboursements aux enchères pour déterminer l'enchère gagnante. Pour une enchère « non évaluée », on ne sait pas si elle aurait suffi ; le jeu ne le dit jamais.

## Développement

Les dossiers d'add-on de ce dépôt sont liés au dossier `AddOns` du jeu par des jonctions de répertoire, pour que le jeu charge toujours la copie de travail :

```powershell
New-Item -ItemType Junction -Path "$env:USERPROFILE\Documents\Elder Scrolls Online\live\AddOns\LibGuildWeekStats" -Target "C:\Coding\eso-guild-weekly-report\LibGuildWeekStats"
New-Item -ItemType Junction -Path "$env:USERPROFILE\Documents\Elder Scrolls Online\live\AddOns\GuildWeeklyReport" -Target "C:\Coding\eso-guild-weekly-report\GuildWeeklyReport"
```

Après une modification, lancez `/reloadui` dans le jeu.

### Traductions

Tous les textes se trouvent dans [`GuildWeeklyReport/lang`](GuildWeeklyReport/lang). `en.lua` est toujours chargé et définit chaque clé. Les autres langues (`de.lua`, `fr.lua`, `es.lua`, `ru.lua`) ne remplacent que les clés qu'elles traduisent. Pour ajouter une langue, copiez `de.lua` en `<code>.lua` (par exemple `jp.lua`) et traduisez les valeurs.

### Versions

```powershell
.\tools\build-release.ps1
```

Cela crée un zip par add-on dans `dist/` (par exemple `GuildWeeklyReport-1.2.0.zip`). Chaque zip ne contient que le dossier de l'add-on, comme ESOUI l'attend. La version est lue dans la ligne `## Version:` de chaque manifeste. Avant une publication :

1. Augmentez `## Version:` et `## AddOnVersion:` dans le manifeste, ainsi que `GWR.version` dans `Main.lua` ou `lib.version` dans `Core.lua`.
2. Mettez `## APIVersion:` à jour avec la version d'API actuelle du jeu (`/script d(GetAPIVersion())`). Seuls les deux premiers nombres sont lus.
3. Vérifiez la `## AddOnVersion:` de chaque bibliothèque requise dans son manifeste et augmentez si besoin les nombres `>=` de `## DependsOn:`.
4. Ajoutez une entrée dans [CHANGELOG.md](CHANGELOG.md). Sur ESOUI, les changements vont dans l'onglet *Changelog*, pas dans la description.

Les descriptions pour ESOUI (BBCode, avec la mention IA, les dépendances et les remerciements en tête) se trouvent dans [`docs/esoui`](docs/esoui). Elles suivent les [règles ESOUI pour les add-ons](https://www.esoui.com/forums/showthread.php?t=9865).

## Licence

[MIT](LICENSE)

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
