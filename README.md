# Standby 🌙

Icona a forma di luna nella barra dei menu di macOS: **un clic e il Mac va in stop**.

- **Clic sinistro**: mette subito il Mac in stop.
- **Clic destro** (o Ctrl+clic): menu con *Metti in stop*, *Spegni solo lo schermo* ed *Esci*.
- Nessuna icona nel Dock, nessuna finestra.

Usa `pmset sleepnow` e `pmset displaysleepnow`: non servono permessi di amministratore.

## Compilare e installare

Doppio clic su `installa.command`, oppure da Terminale:

```bash
./build.sh --install
```

Crea `build/Standby.app`, la firma ad-hoc, la copia in `~/Applications` e la avvia.
Requisiti: macOS 13+, Command Line Tools di Xcode.

## Licenza

MIT
