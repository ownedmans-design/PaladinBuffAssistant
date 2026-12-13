# Paladin Buff Assistant

A lightweight World of Warcraft: Forever paladin blessing tracker with an ElvUI-inspired dark interface.

## Features
- Dark, compact panel with teal accents, draggable title bar and class-colored names.
- Party and raid blessing status.
- English/Russian interface toggle (saved between sessions).
- One-click chat announcement listing the blessings you can provide.
- `/pba` shows or hides the window.

## Blessing abbreviations
| Abbreviation | English name | Meaning |
|---|---|---|
| **BoK** | Blessing of Kings | Короли |
| **BoM** | Blessing of Might | Мощь |
| **BoW** | Blessing of Wisdom | Мудрость |
| **BoL** | Blessing of Light | Свет |

**WoW Forever note:** the current Forever paladin changes remove Blessing of Sanctuary; Salvation is no longer a blessing and can stack with another blessing. The announcement therefore offers BoK, BoM, BoW and BoL, not Sanctuary or Salvation.

## Chat announcement
The button sends a group message (RAID/PARTY), or SAY when solo. It asks players to whisper the English abbreviation: `BoK`, `BoM`, `BoW`, or `BoL`.

## Installation
1. Download this repository.
2. Place the folder in `Interface/AddOns/PaladinBuffAssistant/`.
3. Enable the addon at the character selection screen.

## Compatibility
The addon uses the Wrath-style 3.3.5 API used by the current Forever client. Please test in-game; client builds and server-side class changes can evolve.
