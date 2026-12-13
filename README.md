# Paladin Buff Assistant

A lightweight World of Warcraft: Forever paladin blessing tracker with an ElvUI-inspired dark interface.

## Features
- Dark, compact panel with teal accents, draggable title bar and class-colored names.
- Party and raid blessing icons with remaining-duration timers for each player (BoK, BoM and BoW), refreshed every second.
- Greater Blessing variants are identified with a `G` marker (or `Б` in Russian) next to their remaining timer.
- Whisper request queue: players can whisper `BoK`, `BoM`, `BoW` (also `Kings`, `Might`, `Wisdom`); click the request button to select the requester as your target.
- Range status for each group member.
- Players missing their class-priority blessings are sorted toward the top of the list.
- Raid coverage summary: fully covered players, coverage percentage, and player counts for BoK/BoM/BoW.
- Class filter and an `Issues only` filter for players missing recommended blessings, with expiring buffs or reported out of range.
- Smart issue ordering: missing recommended blessings, expiring tracked buffs and out-of-range players are highlighted in the list; expiring buffs are prioritized.
- `Next target` selects the best remaining player and prints the recommended blessing to cast manually. Selected players are visibly marked as processed for the current cycle; `Reset` starts the cycle again. The next-target action respects the active class and issue filters.
- Blessing source tracking: the addon reads the aura caster where the client exposes it; hovering a blessing icon shows whether it was applied by you or another paladin.
- In-row blessing source markers: `Y`/`Я` means applied by you, `P`/`П` means applied by another paladin, and `?` means the aura caster is known but its class/source could not be confirmed. Hover the icon for the source tooltip.
- Multi-paladin raid overview: shows how many paladins are currently in the group/raid and how many players are missing each of BoK, BoM and BoW. Missing counts are based on whether any tracked version of that blessing is present.
- Live multi-paladin coordination over the WoW addon-message channel: Paladin Buff Assistant clients exchange short heartbeats and per-player blessing claims in the party/raid. When two clients claim the same missing blessing for the same player, a deterministic player-GUID priority selects one paladin as the claimant so the other client suppresses that duplicate recommendation.
- To use live coordination, every participating paladin must have this addon enabled, be in the same party/raid, and keep the PBA panel open. The peer counter shows paladins whose addon has recently sent a heartbeat. Claims expire automatically when updates stop; the addon never casts spells automatically.
- Coordination is advisory and based on each client seeing the same group roster and aura state. It does not negotiate a complete three-blessing assignment or guarantee that another paladin will actually cast their claimed spell.
- Per-paladin blessing slots: an existing blessing from another paladin does not block you from contributing a different blessing. If your own blessing is already active on that player, the addon will not recommend replacing it with another of your blessings; it only recommends refreshing your own blessing when it is close to expiring. If two preferred blessings from other paladins are already present, it can recommend the remaining third blessing.
- The next-target recommendation favors the class-priority blessing and players currently reported in range. Class priorities are simple heuristics and can be adjusted in code.
- Optional sound warning when a tracked blessing has 2 minutes or less remaining; toggle it in the panel (enabled by default).
- Click a player row to select that group member as your target before casting a blessing.
- Click a blessing icon (BoK, BoM or BoW) to select that player as your target and show the corresponding spell name; cast the spell manually.
- English/Russian interface toggle; the announcement is sent in the selected language.
- One-click chat announcement listing the blessings you can provide.
- `/pba` shows or hides the window.

## Blessing abbreviations
| Abbreviation | English name | Meaning |
|---|---|---|
| **BoK** | Blessing of Kings | Короли |
| **BoM** | Blessing of Might | Мощь |
| **BoW** | Blessing of Wisdom | Мудрость |

Blessing of Light (BoL) is not included in the addon's tracked/announced list.

## Chat announcement
The button sends a group message (RAID/PARTY), or SAY when solo. The text follows the selected RU/EN language and asks players to whisper one of: `BoK`, `BoM`, or `BoW`.

## Installation
1. Download this repository.
2. Place the folder in `Interface/AddOns/PaladinBuffAssistant/`.
3. Enable the addon at the character selection screen.

## Compatibility and notes
The addon uses the Wrath-style 3.3.5 API. Range detection first tries `IsSpellInRange` for Blessing of Might and falls back to `CheckInteractDistance` when needed. The fallback is an approximate interaction-distance check, not an exact blessing spell-range measurement. Click a group member's row to make them your target; the addon does not automatically cast spells.
