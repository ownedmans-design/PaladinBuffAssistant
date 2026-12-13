# Paladin Buff Assistant

A lightweight World of Warcraft: Forever paladin blessing tracker with an ElvUI-inspired dark interface.

## Features
- Minimap launcher: a draggable Paladin Buff Assistant icon appears around the minimap; left-click toggles the main panel and right-click opens settings. Its angle is saved between sessions.
- Group-size modes: switch the roster display between 5, 10, 20 and 40 players. The 40-player mode uses a scrollable roster so all raid members remain accessible without making the main window excessively tall.
- Scrollable roster with up to 40 reusable player rows; the selected group-size mode controls how many filtered players are displayed.
- ElvUI-inspired visual refresh: compact dark panels, teal accent hierarchy, consistent Friz Quadrata typography, custom flat buttons with hover/pressed states, subtle row hover highlights and clearer status text.
- Forever two-part character names are displayed as `Main Secondary`; full-name matching is used for group paladin discovery and Whisper requests, with a unique-main-name fallback only when it is unambiguous.
- Party and raid blessing icons with remaining-duration timers for each player (BoK, BoM and BoW), refreshed every second.
- Greater Blessing variants are identified with a `G` marker (or `Б` in Russian) next to their remaining timer.
- Whisper request queue: players can whisper `BoK`, `BoM`, `BoW` (also `Kings`, `Might`, `Wisdom`); click the request button to select the requester as your target.
- Range status for each group member.
- Players missing their class-priority blessings are sorted toward the top of the list.
- Raid coverage summary: fully covered players, coverage percentage, and player counts for BoK/BoM/BoW.
- Per-blessing raid dashboard: shows how many group members currently have BoK, BoM and BoW, plus the total number of tracked blessings expiring within 5 minutes. Expiring counts are calculated from the live aura snapshot each update and are not stored in a persistent cache.
- Class filter and an `Issues only` filter for players missing recommended blessings, with expiring buffs or reported out of range.
- Smart issue ordering: missing recommended blessings, expiring tracked buffs and out-of-range players are highlighted in the list; expiring buffs are prioritized.
- Blessing icons are secure cast buttons: first click a player row to select them as your target, then click BoK/BoM/BoW to cast that blessing on your current target. The click uses WoW's secure action system; the addon does not attempt a protected cast from ordinary Lua code.
- `Next target` selects the best remaining player and prints the recommended blessing. Click the corresponding blessing icon afterward to cast it on that selected target. Selected players are visibly marked as processed for the current cycle; `Reset` starts the cycle again. The next-target action respects the active class and issue filters.
- Blessing source tracking: the addon reads the aura caster where the client exposes it; hovering a blessing icon shows whether it was applied by you or another paladin.
- In-row blessing source markers: `Y`/`Я` means applied by you, `P`/`П` means applied by another paladin, and `?` means the aura caster is known but its class/source could not be confirmed. Hover the icon for the source tooltip.
- Multi-paladin raid overview: shows how many paladins are currently in the group/raid and how many players are missing each of BoK, BoM and BoW. Missing counts are based on whether any tracked version of that blessing is present.
- Source-aware coordinated assignments: the addon reads each tracked aura's caster GUID from the current unit-aura snapshot. If an active PBA paladin has already applied a blessing to that target, that paladin's blessing slot is treated as occupied and they are not assigned a second blessing there.
- Paladin specialization is detected from the active talent tree and shared in the heartbeat: Holy prioritizes BoW, Protection prioritizes BoK, and Retribution prioritizes BoM. Target-class preferences are used as fallback ordering, followed by the remaining blessing types.
- The assigned blessing is marked with a small `>` beside its icon; hovering the icon identifies the blessing assigned to your paladin. A paladin with their own blessing already active on that target is only offered a refresh when it is close to expiring.
- Assignment is recalculated from recent heartbeats (30-second peer timeout). The peer cache is pruned when a heartbeat expires or its paladin leaves the group. Aura caster GUIDs are held only in the current update snapshot; there is no persistent aura-GUID cache. Processed-target and warning caches are also pruned against the current group roster. Every participating paladin needs the addon and must keep its panel open. Talent-tree detection identifies the dominant talent tab, not a manually selected role; specialization priorities are heuristics and may need tuning for the Forever realm.
- Per-paladin blessing slots are determined by aura caster GUIDs when the client exposes them. A paladin who already applied one tracked blessing to a target is skipped for further assignments to that target. If the local paladin's own blessing is active, only that same blessing can be suggested for refresh when it is close to expiring. If the caster GUID is unavailable or the caster is not a currently active PBA paladin, the aura still counts as present and blocks assignment of that blessing type, but it cannot be used to identify a paladin's occupied slot.
- The next-target recommendation favors the class-priority blessing and players currently reported in range. Class priorities are simple heuristics and can be adjusted in code.
- Smart refresh: the addon recommends refreshing your own blessing when it has 5 minutes or less remaining, and prioritizes players with expiring blessings in the roster and `Next target` queue.
- Staged expiry alerts at 5, 2 and 1 minute. Each threshold is alerted once per aura expiration; a refreshed aura gets a new alert cycle. Sound can be toggled in the panel (enabled by default).
- Refresh recommendations use the live aura snapshot and source GUID assignment: an existing blessing is not treated as missing, and a paladin already identified as its caster is not assigned another blessing on that target. This avoids duplicate assignments based on the aura data currently visible to the client.
- Assignment tracking: locally assigned blessings are tracked per current group target and blessing. A task completes when its aura appears, or when a refresh extends the recorded expiration; the tooltip identifies the aura caster when available. Completed tasks receive a check mark, and pending/completed totals appear beside the processing-cycle counter. Pending tasks are cleared if the assignment moves elsewhere, and assignment state is pruned when players leave the group. This is local tracking based on the client's visible aura snapshot, not a server-confirmed cast log; other paladins' task lists are not synchronized.
- Click a player row to select that group member as your target before casting a blessing.
- Click a blessing icon (BoK, BoM or BoW) to select that player as your target and show the corresponding spell name; cast the spell manually.
- English/Russian interface toggle; the announcement is sent in the selected language.
- One-click chat announcement listing the blessings you can provide.
- `/pba` shows or hides the window.
- Version 1.0 window settings: save the panel position between sessions; adjust width and height; cycle panel opacity; toggle compact scale; restore the default position; and switch between Raid 10, Raid 25, Raid 40 and Dungeon size presets. Settings are stored in `PaladinBuffAssistantDB` and persist between sessions.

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
