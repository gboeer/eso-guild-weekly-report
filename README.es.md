# Guild Weekly Report

[English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | **Español** | [Русский](README.ru.md)

Add-ons de Elder Scrolls Online para líderes de gremios comerciales. Recopilan estadísticas semanales de tu gremio y las convierten en un mensaje de gremio listo para publicar.

> **Aviso sobre IA:** gran parte del código se escribió con la ayuda de un asistente de programación con IA (Claude, de Anthropic).

![La ventana del informe semanal: ventas, mejores vendedores, objetos más vendidos y el mensaje de gremio generado](docs/images/weekly_report.png)

Este repositorio contiene dos add-ons, que se publican por separado en ESOUI:

| Carpeta | Tipo | Función |
| --- | --- | --- |
| [`LibGuildWeekStats`](LibGuildWeekStats) | Biblioteca | Recopila y analiza los datos (sin interfaz). Otros add-ons pueden usarla. |
| [`GuildWeeklyReport`](GuildWeeklyReport) | Add-on | Ventana de informe, generador de mensajes, resumen de pujas de comerciante y ajustes. |

## Para qué sirve

1. **Escribir el mensaje semanal del gremio en segundos.** Justo después del cambio de comerciante, el mensaje de la semana pasada ya está redactado: dónde está el nuevo comerciante, cuánto costó, cuánto ganó el gremio la semana pasada y cuánto oro se donó al banco del gremio. El texto sale de una plantilla que puedes editar libremente, y lo publicas como mensaje del día o en el chat del gremio. Para Discord, el botón **Discord** convierte el mensaje en Markdown de Discord para copiar y pegar.
2. **Llevar el control de las pujas de comerciante.** En ESO las pujas son ocultas y los precios varían muchísimo según el comerciante y el lugar. La única forma de estimar lo que cuesta un comerciante es recordar tus propias pujas ganadas y superadas. El add-on registra cada puja por comerciante y por semana, y muestra qué pujas ganaron, fueron superadas o no se evaluaron. El historial de pujas se guarda de forma permanente (LibHistoire solo guarda el historial del gremio durante un tiempo limitado) y se puede exportar como CSV. Al pujar por un comerciante, un recuadro bajo la ventana de pujas del juego muestra vuestra última puja por ese comerciante y si ganó.
3. **Estadísticas para el líder del gremio.** Mejores vendedores y objetos más vendidos, ventas por tipo de objeto (armas, armaduras, joyas, consumibles, materiales, ... con subcategorías), el valor total del banco del gremio, el impuesto del gremio, las donaciones y las retiradas.

Disponible en **inglés**, **alemán**, **francés**, **español** y **ruso**.

## Requisitos

**LibGuildWeekStats**
- Obligatorio: LibHistoire, LibAsync
- Opcional: Master Merchant (precios), Tamriel Trade Centre (precios de respaldo), AwesomeGuildStore (ubicaciones de los comerciantes), LibDebugLogger

**GuildWeeklyReport**
- Obligatorio: LibGuildWeekStats, LibAddonMenu-2.0

Todos están disponibles en [ESOUI](https://www.esoui.com/) y a través de Minion.

## Instalación

**Con Minion (recomendado):** busca *Guild Weekly Report* e instálalo. Minion instala también las bibliotecas necesarias.

**A mano:** copia las carpetas del add-on en la carpeta `AddOns` del juego.

1. Descarga el add-on: o bien los zips de ESOUI, o bien este repositorio con *Code → Download ZIP* en GitHub. Descomprímelo.
2. Copia las carpetas `GuildWeeklyReport` y `LibGuildWeekStats` en la carpeta `AddOns`:
   - Windows: `Documentos\Elder Scrolls Online\live\AddOns` (con OneDrive a menudo `OneDrive\Documentos\Elder Scrolls Online\live\AddOns`)
   - macOS: `~/Documents/Elder Scrolls Online/live/AddOns`
   - Para el servidor de pruebas (PTS), usa `pts` en lugar de `live`.
3. Instala del mismo modo las bibliotecas necesarias: LibHistoire, LibAsync y LibAddonMenu-2.0 (todas en ESOUI).
4. Inicia el juego (o ejecuta `/reloadui`) y comprueba en *Complementos*, en la selección de personaje, que todo está activado.

Las carpetas deben estar directamente en `AddOns`, sin ningún nivel de carpeta extra en medio:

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

Una descarga de GitHub se descomprime en `eso-guild-weekly-report-main/`. Copia solo las dos carpetas del add-on, no la carpeta entera.

## Uso

| Comando | Acción |
| --- | --- |
| `/gwr` | Abrir o cerrar la ventana de informe |
| `/gwr bids` | Abrir el resumen de pujas de comerciante |
| `/gwr export` | Historial de pujas del gremio seleccionado como CSV para copiar |
| `/gwr status` | Mostrar el estado de la recopilación de datos por gremio |
| `/gwr location <texto>` | Fijar a mano la ubicación del comerciante actual |
| `/gwr bank` | Valorar ahora el banco del gremio abierto |
| `/gwr reset` | Descartar y volver a leer los datos del gremio seleccionado |
| `/gwrsettings` | Abrir los ajustes |

Ambas ventanas se pueden asignar a teclas en *Controles → Guild Weekly Report*.

### Cómo se evalúan las pujas

El juego asigna los comerciantes a cada gremio así:

1. Primero se evalúa la puja más alta.
2. En caso de empate, gana la puja más antigua.
3. En cuanto una puja gana, las demás ya no se evalúan.

Todas las pujas que no ganaron se reembolsan en el cambio de comerciante. La biblioteca asocia estos reembolsos a las pujas para determinar la ganadora. De una puja «no evaluada» no se sabe si habría bastado; el juego nunca lo dice.

## Desarrollo

Las carpetas de los add-ons de este repositorio se enlazan a la carpeta `AddOns` del juego con uniones de directorio (junctions), para que el juego cargue siempre la copia de trabajo:

```powershell
New-Item -ItemType Junction -Path "$env:USERPROFILE\Documents\Elder Scrolls Online\live\AddOns\LibGuildWeekStats" -Target "C:\Coding\eso-guild-weekly-report\LibGuildWeekStats"
New-Item -ItemType Junction -Path "$env:USERPROFILE\Documents\Elder Scrolls Online\live\AddOns\GuildWeeklyReport" -Target "C:\Coding\eso-guild-weekly-report\GuildWeeklyReport"
```

Después de un cambio, ejecuta `/reloadui` en el juego.

### Traducciones

Todos los textos están en [`GuildWeeklyReport/lang`](GuildWeeklyReport/lang). `en.lua` se carga siempre y define todas las claves. Los demás idiomas (`de.lua`, `fr.lua`, `es.lua`, `ru.lua`) solo sobrescriben las claves que traducen. Para añadir un idioma, copia `de.lua` a `<código>.lua` (por ejemplo `jp.lua`) y traduce los valores.

### Versiones

```powershell
.\tools\build-release.ps1
```

Esto crea un zip por add-on en `dist/` (por ejemplo `GuildWeeklyReport-1.1.0.zip`). Cada zip contiene solo la carpeta del add-on, como espera ESOUI. La versión se lee de la línea `## Version:` de cada manifiesto. Antes de publicar una versión:

1. Sube `## Version:` y `## AddOnVersion:` en el manifiesto, y también `GWR.version` en `Main.lua` o `lib.version` en `Core.lua`.
2. Actualiza `## APIVersion:` a la versión actual de la API del juego (`/script d(GetAPIVersion())`). Solo se leen los dos primeros números.
3. Comprueba la `## AddOnVersion:` de cada biblioteca necesaria en su manifiesto y sube los números `>=` de `## DependsOn:` si hace falta.
4. Añade una entrada en [CHANGELOG.md](CHANGELOG.md). En ESOUI, los cambios van en la pestaña *Changelog*, no en la descripción.

Los textos de descripción para ESOUI (BBCode, con el aviso sobre IA, las dependencias y los créditos al principio) están en [`docs/esoui`](docs/esoui). Siguen las [normas de ESOUI para add-ons](https://www.esoui.com/forums/showthread.php?t=9865).

## Licencia

[MIT](LICENSE)

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
