# Standby 🌙

**🇮🇹 Italiano** · [🇬🇧 English](#english)

Icona a forma di luna nella barra dei menu di macOS: **un clic e il Mac va in stop**.

- **Clic sinistro**: mette subito il Mac in stop.
- **Clic destro** (o Ctrl+clic): menu con *Metti in stop*, *Spegni solo lo schermo* ed *Esci*.
- Nessuna icona nel Dock, nessuna finestra.
- È in italiano e in inglese: segue la lingua del Mac.

Usa `pmset sleepnow` e `pmset displaysleepnow`: non servono permessi di amministratore.

## Compilare e installare

Doppio clic su `installa.command`, oppure da Terminale:

```bash
./build.sh --install
```

Crea `build/Standby.app`, la firma ad-hoc, la copia in `~/Applications` e la avvia.
Requisiti: macOS 13+, Command Line Tools di Xcode.

---

<a id="english"></a>

## English

A moon icon in the macOS menu bar: **one click and your Mac goes to sleep**.

- **Left click**: puts the Mac to sleep right away.
- **Right click** (or Ctrl-click): menu with *Sleep now*, *Turn off display only* and *Quit*.
- No Dock icon, no window.
- The app is in Italian and English and follows the language of your Mac.

It uses `pmset sleepnow` and `pmset displaysleepnow`: no administrator rights needed.

### Build and install

Double-click `installa.command`, or from Terminal:

```bash
./build.sh --install
```

It creates `build/Standby.app`, signs it ad hoc, copies it to `~/Applications` and opens it.
Requirements: macOS 13+, Xcode Command Line Tools.

## Licenza · License

© 2026 guitarman344 · progetto [AlexTech.ai](https://alextech.ai)

🇮🇹 Codice distribuito con licenza [Apache 2.0](LICENSE): puoi usarlo, modificarlo e ridistribuirlo conservando licenza e note di copyright. Nessuna garanzia.

🇬🇧 Code released under the [Apache License 2.0](LICENSE): you may use, modify and redistribute it, keeping the license and copyright notices. No warranty.
