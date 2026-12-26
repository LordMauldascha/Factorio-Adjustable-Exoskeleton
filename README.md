<div align="center">

<img src="thumbnail.png" alt="Exoskeleton with a gear and a slider" width="144">

# Adjustable Exoskeleton

**Too fast in late game? Set your own exoskeleton speed limit and toggle it with one click.**

![Factorio 2.1](https://img.shields.io/badge/Factorio-2.1-orange)
![Version 0.0.3](https://img.shields.io/badge/version-0.0.3-blue)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE.txt)

</div>

A power armor full of exoskeletons is great for crossing the map and terrible for placing a single inserter. With this mod you choose how fast you want to run, for example 500% instead of 1150%, and switch between that and full speed whenever you like.

<div align="center">

<img src="docs/window.png" alt="Speed limit window with slider, number field and save button (German translation)">
&nbsp;&nbsp;
<img src="docs/shortcuts.png" alt="Both shortcuts in the shortcut bar">

<sub>The speed limit window (German translation) and the two shortcuts</sub>

</div>

## Features

- **Speed limit window** with a slider and a number field that stay in sync. Drag to a share of your maximum speed, or type the exact speed you want.
- **Toggle shortcut and hotkey** (`Shift + Alt + E`) to switch between your limit and full speed.
- **Shows your real maximum speed**, including exoskeleton quality and movement speed bonuses of your force.
- **Adapts to your equipment.** A limit of 500% stays 500% when you add or remove exoskeletons. If your maximum is lower than the limit, you simply run at your maximum.
- **Per-player settings**, stored in the save game.
- Works with and without Space Age.
- English and German translation.

## Usage

The mod adds two shortcuts. Pin them to your shortcut bar through the shortcut selection menu.

| | Shortcut | What it does |
|:---:|---|---|
| <img src="graphics/icons/settings.png" alt="" width="32"> | **Set exoskeleton speed limit** | Opens the window to choose your speed |
| <img src="graphics/icons/toggle.png" alt="" width="32"> | **Toggle exoskeleton speed limit** | Switches the limit on or off |

1. Open the settings and pick a speed with the slider or the number field.
2. Click **Save** or press Enter in the number field.
3. Use the toggle shortcut or press `Shift + Alt + E` to switch the limit on. The shortcut stays highlighted while the limit is active. You can change the hotkey in the control settings.

Moving the slider all the way to the right means no limit: you always run at your maximum speed.

## Installation

1. Download `adjustable_exoskeleton_0.0.3.zip` from the [latest release](https://github.com/LordMauldascha/Factorio-Adjustable-Exoskeleton/releases/latest).
2. Move the zip file into your Factorio `mods` folder. Do not extract it.
   - Windows: `%APPDATA%\Factorio\mods`
   - Linux: `~/.factorio/mods`
   - macOS: `~/Library/Application Support/factorio/mods`
3. Restart Factorio.

Requires Factorio 2.1.

## Good to know

- **Switch the limit off before you remove the mod.** Otherwise your character may stay slow in that save.
- Other mods that change the character's running speed may conflict with this one.

## Feedback

Found a bug or have an idea? [Open an issue](https://github.com/LordMauldascha/Factorio-Adjustable-Exoskeleton/issues).

## License

Distributed under the [MIT license](LICENSE.txt).

The exoskeleton artwork is an original Factorio graphic by Wube Software and is not covered by this license. See [NOTICE.txt](NOTICE.txt).
