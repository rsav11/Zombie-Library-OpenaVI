# Getting started

## Install

Download the latest `ZombieLibrary-<version>-setup.exe` from the project's releases and run it. It installs for your Windows
account without administrator rights, adds Zombie library to the Start menu, and is removed under **Settings > Apps**. Your
Zombie library settings stay when you remove it. Zombie library then tells you about new versions when it starts and installs them if you
say yes; **Options** turns that off, or installs them without asking.

To use Zombie library without installing it, download the `ZombieLibrary-<version>-win-x64` zip instead, unzip it anywhere and run
`ZombieLibrary.App.exe`. It needs nothing else installed. Both hold:

- `cli\zombielibrary.exe`, the [command line](cli.md);
- `plugins\`, the game plugins the [ASI Manager](mods.md) installs.

To build from source instead, see the main [README](../../README.md#building-from-source).

## Choose a game

On first start Zombie library lists the games it finds. Pick one, or browse to its folder:

| Game | Folder to choose |
|---|---|
| GTA V Legacy / Enhanced | the folder with `GTA5.exe` / `GTA5_Enhanced.exe` |
| GTA VI (Xbox Series) | the game folder copied from the console (it holds `MicrosoftGame.Config`) |
| RDR2 | the folder with `RDR2.exe` |
| GTA IV / EFLC, Max Payne 3 | the game folder |

Closing the game picker without choosing closes Zombie library. To work on another game, restart Zombie library: the picker shows
at every start unless you turned off *Show 'Select game and platform' dialog on startup* in **Options**.

## Import keys

Rockstar's archives are encrypted. Zombie library ships no keys: it reads them from your own copy of the game.

- **GTA V**: Zombie library finds the AES key in your `GTA5.exe`. The rest comes from a key file you provide: `gtav_ng_key.dat`
  and `gtav_ng_decrypt_tables.dat`, or CodeWalker's `magic.dat`. A banner offers **Import keys...** until they are in.
- **GTA VI**: Zombie library looks for them in the folder's `game_scarlett_master.exe` by itself; **Import keys...** in the banner
  takes them from another copy of it, or from `tables.bin` and `keys.bin` you provide.
- **RDR2**: import from a local OpenIV 4.1 install or a compatible key file.

## Where Zombie library keeps its files

Everything Zombie library saves goes to `%LOCALAPPDATA%\ZombieLibrary`:

| Path | What |
|---|---|
| `settings.json` | your settings and game folders (change them in **Options**, not by hand) |
| `Keys\` | the keys you imported |
| `Names\`, `Meta\` | file and metadata names Zombie library learned |
| `port\`, `Porter\` | work files of the GTA VI porters (`Porter\`: clothes) |
| `logs\crash-<time>.txt` | details of any error that closed Zombie library, for bug reports |

To try something without touching your real settings, set `ZOMBIELIBRARY_DATA_FOLDER` to another folder before starting
Zombie library.
