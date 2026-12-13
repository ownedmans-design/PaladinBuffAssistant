# Paladin Buff Assistant

A lightweight World of Warcraft addon for tracking paladin blessings on party and raid members.

## Features (0.1.0)
- Shows party/raid members and whether a recognized paladin blessing is present.
- Highlights members without a tracked blessing.
- Displays a class-based blessing suggestion as a reminder.
- Toggle the window with `/pba`.

## Installation
1. Download or clone this repository.
2. Place the `PaladinBuffAssistant` folder in `Interface/AddOns/`.
3. Enable the addon at the character selection screen.

## Compatibility
Initial implementation targets the Wrath-era 3.3.5-style addon API. The target client build should be verified against the exact WoW Forever client before release.

## Current limitations
- Suggestions are generic class-based reminders, not a fully configurable raid assignment engine.
- The display recognizes standard and greater blessing names available in the client locale.
- The window lists up to 16 members at once.
- No automatic spell casting; the addon only displays status.

## Commands
- `/pba` — show or hide the tracker.

## Development
This is an initial MVP. Next steps: configurable blessing priorities, per-player assignments, localized spell matching, and UI options.
