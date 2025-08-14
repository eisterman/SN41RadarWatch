# SN41 Radar Watch
World of Warship Modpack version: 14.7.0

### Come installare
Nella cartella di World of Warships identificare la code version attualmente in uso e andare/creare le mod folder:
`steam/steamapps/common/World of Warships/bin/10374819/res_mods/`
Assicurarsi che nella root esista VUOTO un file chiamato `PnFModsLoader.py`. La sua esistenza dice a WoWs di caricare le mod.

Aggiungere a questo punto nella cartella `PnFMods` una cartella per la mod, chiamata ad esempio `SN41RadarWatch`.

Copiare in questa cartella il file Python `Main.py` e il file SWF `Main.swf` presente nella cartella bin in questa repo.

Cerchero di far modo che il file committato sia sempre aggiornato. Nel caso peggiore che non sia cosi puo venir ricompilato con una Adobe Flash Toolchain.

### Info Utili
La Toolchain utilizzata e' Apache Flux, con come target un file SWF.

### Link Utili
- https://github.com/wgmods/ModSDK/ Repository con i binary modpack, tra cui le versioni aggiornate di `wows_library.swc`
- https://github.com/wgmods/Mods-API-Documentation Documentazione ufficiale Wargaming sulle API Python e Flash
- Ci sono delle guide generiche al modding sul Discord ufficiale World of Warships. Un po' outdated e terribili ma sufficienti per iniziare.
