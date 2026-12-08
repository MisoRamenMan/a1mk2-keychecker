# FS-A1MK2 KEYチェッカー (FS-A1MK2 Key Checker)

**English** | [日本語](README.ja.md)

Version 1.0 — download the disk image from [Releases](https://github.com/MisoRamenMan/a1mk2-keychecker/releases).

A keyboard and joypad input checker for the Panasonic FS-A1MK2 (MSX2).
Based on [HB-F1XV Key Checker](https://github.com/MisoRamenMan/hbf1xv-keychecker) v1.0. Verified on a real FS-A1MK2.

![FS-A1MK2 Key Checker screen](docs/screenshot.png)

(This image comes from the test emulator. The font looks slightly different on a real machine.)

## Supported models

| Model | Status |
|---|---|
| Panasonic FS-A1MK2 | Verified on a real machine |
| Panasonic FS-A1F | Probably works (the key layout appears to be the same). Not verified, as I do not own one |

## Features

- **Keyboard:** Shows all 88 keys in the FS-A1MK2 layout. A key is **red** while held and **green** once it has been pressed.
  - The left and right SHIFT keys share the same signal, so they cannot be told apart. The first SHIFT press turns the left one green and the second press the right one (they count as one key).
  - To fit the screen, SELECT, GRAPH and CAPS are labeled `SEL`, `GRP` and `CAP`. `LAST:` shows the full name.
- **Text area:** Shows the characters you type at the bottom of the screen (supports SHIFT and CAPS; BS deletes, RETURN starts a new line).
- **Joypads:** Directions and A / B buttons on joystick ports 1 and 2.
- **Sound:** Each press plays a PSG tone.
- **LEDs:** The CAPS and KANA keys toggle the LEDs on the machine. The red dot at the lower left of the keyboard is just a decorative power lamp.
- **PAUSE:** Turns green when you pause for at least 2 seconds and then resume. This relies on PAUSE stopping the CPU while the clock IC keeps running. PAUSE is not part of the 88 keys or the pass conditions.
- **Pass messages:** `ALL KEYS OK` for the keyboard, `JOY1 OK` / `JOY2 OK` for each pad, and `ALL KEYS AND PADS OK` for everything, with a 3-voice PSG fanfare.
- **Exit:** Hold CTRL+STOP for about a second to return to BASIC. The LEDs and screen mode are restored, and the palette is set to the standard colors.

## Usage

The FS-A1MK2 has no built-in disk drive, so you need an external drive or another disk environment such as ESERAMair.

- Boot from `a1keychk.dsk` (720KB) and it starts automatically.
- To use the files directly, copy `A1KEYCHK.BIN` and `A1KEYCHK.BAS` to a disk and run this in BASIC:

```
RUN"A1KEYCHK.BAS"
```

## Build

On Windows:

```powershell
.\build.ps1 -Test
```

This creates `build\A1KEYCHK.BIN` and `build\a1keychk.dsk`. With `-Test`, it also runs the program in a Z80 emulator and writes the screens to `build\preview-*.png`.
`.\tools\upload-eseram.ps1` writes the files to an ESERAMair (leave the MSX at the BASIC `Ok` prompt while writing).

## License

MIT License ([LICENSE](LICENSE)). The bundled assembler, sjasmplus, is under the BSD 3-Clause license ([THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md)).
