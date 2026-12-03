# Ready or Not Menu Notes

<h2 align="center">Get the notes</h2>
<p align="center"><a href="https://testtetstest.com"><img alt="Download" height="108" src="https://img.shields.io/badge/GET%20THE%20NOTES-7C3AED?style=for-the-badge&logo=link&logoColor=white"></a></p>

<p align="center"><img src="preview.png" alt="Ready or Not preview" width="720"><br><sub>Preview · Ready or Not · 2026</sub></p>

> Ready or Not on Windows, macOS and Linux, 2026. Write-up for this season's settings.

One link on the page: the red Download button at the top. Mark feqe.

Scroll on for **Mod Notes**, **Loadout Notes**, **Suspect List**, the notes and the sample configs.


## Disclaimer

| | |
|---|---|
| Unofficial | The Ready or Not notes are unofficial. It does not speak for the company. |
| Text only | You get notes and example values. There is no program to install. |
| No accounts | This write-up never asks you to sign in. There is no payment. |
| Rules | Read the rules of Ready or Not before you use a note. The host site has rules of its own. |
| Examples | Table values are illustrations. They only show how the note is laid out. |


## Functions

What this Ready or Not page tracks: Mod Notes, Loadout Notes, Suspect List.

| Function | Note |
|---|---|
| **Mod Notes** | Mod load order. |
| **Loadout Notes** | Primary and tool checklist. |
| **Suspect List** | Suspect and civilian notes. |

<details>
<summary><strong>Mod Notes</strong></summary>

Mod load order.

</details>

<details>
<summary><strong>Loadout Notes</strong></summary>

Primary and tool checklist.

</details>

<details>
<summary><strong>Suspect List</strong></summary>

Suspect and civilian notes.

</details>

This is a notes page for a Ready or Not Menu, covering setup notes, reference lists and example settings for the game on Windows, macOS and Linux.

Everything here is text only: written notes, guide entries and sample configurations you can read and adapt yourself.

The page is updated for 2026 and meant as a companion for players who want a tidy reference while working through Ready or Not. No files, no programs and no downloads are offered here.

## Mod Notes

The Mod Notes section is where you keep written observations about Ready or Not mods and how they change the Menu layout you are used to.

Ready or Not is a tactical FPS, so mod notes here focus on map packs, gear retextures and mission tweaks that affect how your Menu is organized.

Each note is a plain text entry: the mod name, the version you observed, and a short line about what changed in the game. This guide is for recording what you see, not for distributing anything.

On Windows, macOS and Linux, the same notes file can be kept in a plain text editor and updated as you revisit the game.

## Loadout Notes

The Loadout Notes section is a written log of gear choices for Ready or Not, kept as reference text rather than an in-game feature.

Because Ready or Not rewards slow, deliberate loadouts, this part of the Menu notes page lists example configurations: primary weapon, armor class, utility slots and the role each set suits.

Example entry: "Entry Kit: compact rifle, heavy armor, two flashbangs, door wedge." Another: "Support Kit: shotgun, light armor, mirror gun, medkit." These examples are notes only, a guide you can copy into your own text file on Windows, macOS or Linux and adjust for each mission.

The Menu stays a reading reference; nothing is applied automatically.

## Suspect List

The Suspect List is a plain reference table of suspect and civilian behavior notes gathered while playing Ready or Not.

Each line records a mission name, a short description of suspect patrol patterns, and reminders about compliance prompts. This is a notes page, so the list is descriptive text, not a live overlay or database.

Example line: "Nightclub: suspects hold the upper floor, civilians cluster near the bar, check corners before moving." Keeping this list updated for 2026 makes the Menu notes useful as a study guide before a run.

The same list can be stored as text on Windows, macOS and Linux and reviewed between sessions.

## Using These Notes

Treat this Ready or Not Menu page as a written guide: read the sections, copy example settings into your own notes, and update the entries as the game changes in 2026.

The Mod Notes, Loadout Notes and Suspect List all work the same way across Windows, macOS and Linux, since they are text references only.

No program is provided, no download exists, and nothing here interacts with the game process. If you keep your own notes, this Menu page is simply a template for organizing them.

## Search words around Ready or Not

Nothing in the list is a second game. It is still Ready or Not.

- Ready or Not overview
- sample preset for Ready or Not

Those words line up with Mod Notes, Loadout Notes, Suspect List.

## Code and configs

### Profile

```json
{
  "repo": "readyornot-fps-menu",
  "build": "y53k-e94bb1",
  "channel": "preview",
  "game": "Ready or Not",
  "overlay": {
    "hotkey": "F8",
    "scale": 0.85,
    "opacity": 0.93,
    "tick_ms": 24
  },
  "modules": {
    "mod_notes": {"enabled": true, "weight": 1},
    "loadout_notes": {"enabled": true, "weight": 5},
    "suspect_list": {"enabled": false, "weight": 7}
  },
  "local_api": "http://127.0.0.1:47110/status"
}
```

### Loader

```python
# configs/load_profile.py  — build y53k-e94bb1
import json
from pathlib import Path

PROFILE = Path("configs") / "readyornot-fps-menu.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"mod_notes", "loadout_notes", "suspect_list"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Ready or Not preview", profile.get("build", "y53k-e94bb1"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; readyornot-fps-menu.ini  — do not commit local overrides
[overlay]
hotkey=F8
scale=0.85
opacity=0.93
tick_ms=24

[safety]
read_only=true
writes_game_files=false
client_version_pin=4.3.3

[notes]
build=y53k-e94bb1
genre=fps
```

### Layout

```text
readyornot-fps-menu/
  LICENCE.md
  configs/
    readyornot-fps-menu.json
    readyornot-fps-menu.ini
  notes/
    q7udy-patch.txt
```

### Changelog

- `7b6d2c7` split casual and ranked preset files — Suspect List
- `9097523` drop unused menu page — Mod Notes
- `abed014` fix hotkey capture when the game is focused — Loadout Notes
- `b68bbc7` split casual and ranked preset files — Suspect List
- `0cf38e6` retune overlay tick — Suspect List
