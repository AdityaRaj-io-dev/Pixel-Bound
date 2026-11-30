<div align="center">

```
 ____  _____  _______ _        ____   ___  _   _ _   _ ____
|  _ \|_ _\ \/ / ____| |      | __ ) / _ \| | | | \ | |  _ \
| |_) || | \  /|  _| | |      |  _ \| | | | | | |  \| | | | |
|  __/ | | /  \| |___| |___   | |_) | |_| | |_| | |\  | |_| |
|_|   |___/_/\_\_____|_____|  |____/ \___/ \___/|_| \_|____/
```

### 🌸 Jump. Double-jump. Don't fall. 🌸

*A 2D pixel-art adventure platformer made with **Godot 4** & **GDScript***

![Godot](https://img.shields.io/badge/Godot-4.7.2-478CBF?style=for-the-badge&logo=godotengine&logoColor=white)
![GDScript](https://img.shields.io/badge/GDScript-100%25-3b82f6?style=for-the-badge)
![Pixel Art](https://img.shields.io/badge/Style-Pixel%20Art-e11d74?style=for-the-badge)
![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20Web%20%7C%20Android-16a34a?style=for-the-badge)

**🎓 Innovation & Design Thinking Lab · B.Tech CSE (Sec B) · HIET Ghaziabad · Powered by Sunstone**

<br>

[![Download](https://img.shields.io/badge/⬇_DOWNLOAD_GAME_(.exe)-Windows-e11d74?style=for-the-badge)](../../releases/latest)
[![Watch Demo](https://img.shields.io/badge/▶_WATCH_DEMO-YouTube-ff0000?style=for-the-badge&logo=youtube&logoColor=white)](https://youtu.be/QdM5wGfVkKo)

<br>

![Pixel Bound gameplay](docs/screenshots/01-level-start.png)

</div>

---

## 🕹️ PRESS START

> **"The floor is a suggestion. The sky is a platform. Your second jump is a secret weapon."**

You play as a tiny pink hero in a world built from red bricks, golden tiles and floating platforms. The gaps are wide, the platforms move, and one jump is never enough.

Cross the level, master the **double jump**, and whatever you do... **don't fall off the screen.** 😅

<div align="center">

| 🎯 MISSION | ⚡ SPECIAL MOVE | 🎮 FEEL |
|:---:|:---:|:---:|
| Cross the gaps and reach the end of the level | Mid-air **double jump** clears wide pits | Simple controls, crisp arcade timing |

</div>

---

## 🗺️ LEVEL SELECT (Table of Contents)

| Level | Zone | What you'll find |
|:---:|---|---|
| 🟢 **00** | [Download & Play](#-level-00--download--play) | The `.exe`, ready to run |
| 🟣 **01** | [Cutscenes](#-level-01--cutscenes-videos) | Demo, error and presentation videos |
| 🔴 **02** | [Gallery](#-level-02--gallery) | Screenshots from the game |
| 🟡 **03** | [Controls](#-level-03--controls) | How to play |
| 🔵 **04** | [Hero Stats](#-level-04--hero-stats) | Physics & character sheet |
| 🟠 **05** | [Under the Hood](#-level-05--under-the-hood) | Architecture & code |
| 🟤 **06** | [Build It Yourself](#-level-06--build-it-yourself) | Run from source & export |
| ⚫ **07** | [Boss Fights](#-level-07--boss-fights-challenges) | Bugs we beat |
| 🌈 **08** | [Next Expansion](#-level-08--next-expansion-v20-roadmap) | v2.0 roadmap |
| 👑 **09** | [Player Select](#-level-09--player-select-the-team) | The team |

---

## 🟢 LEVEL 00 · DOWNLOAD & PLAY

No Godot needed. Just download and run.

1. Go to the **[Releases page](../../releases/latest)**.
2. Download **`PixelBound-Windows.zip`**.
3. Extract the zip.
4. Double-click **`PixelBound.exe`**. 🎉

> ⚠️ **Windows SmartScreen may warn you** ("Windows protected your PC") because the game isn't digitally signed.
> Click **More info → Run anyway**. The full source code is in this repo, so you can check exactly what the game does.

**System:** Windows 10/11 (64-bit) · a keyboard · fast fingers

---

## 🟣 LEVEL 01 · CUTSCENES (VIDEOS)

<div align="center">

| 🎬 Cutscene | What happens | Watch |
|:---:|---|:---:|
| ▶ **The Demo** | Full gameplay walkthrough running live in Godot | [**Play**](https://youtu.be/QdM5wGfVkKo) |
| 🐞 **The Glitch** | The error we hit while building, caught on video | [**Play**](https://youtu.be/H1wk41aWReY) |
| 📽 **The Briefing** | Our project presentation, explained | [**Play**](https://youtu.be/rDoihIW0AuU) |

</div>

📄 Slides are in the repo too: [`PDF`](docs/Pixel-Bound-Presentation.pdf) · [`PPTX`](docs/Pixel-Bound-Presentation.pptx)

---

## 🔴 LEVEL 02 · GALLERY

<div align="center">

**🧱 Level start: red brick world**
![Level start](docs/screenshots/01-level-start.png)

**📦 Crates, golden tiles & moving platforms**
![Crates](docs/screenshots/02-crates-and-moving-platforms.png)

**🦘 DOUBLE JUMP! Mid-air, spinning**
![Double jump](docs/screenshots/03-double-jump.png)

**🌿 The grassy world**
![Grass world](docs/screenshots/04-grass-world.png)

**💀 Oops. You fell. Hit RESTART.**
![Restart](docs/screenshots/05-restart-screen.png)

</div>

---

## 🟡 LEVEL 03 · CONTROLS

<div align="center">

| ⬅️ MOVE LEFT | ➡️ MOVE RIGHT | ⬆️ JUMP (×2) |
|:---:|:---:|:---:|
| `A` or `←` | `D` or `→` | `SPACE` or `W` or `↑` |

</div>

**🧠 Pro tips**
- **First jump** launches you from the ground.
- **Second jump** can be triggered any time in mid-air, before you land.
- You get **max 2 jumps**, and landing refills them.
- Time your second jump at the *peak* of the first one to clear the widest gaps.

---

## 🔵 LEVEL 04 · HERO STATS

```
╔══════════════════════════════════════╗
║   🌸  PINK HERO  ·  CHARACTER SHEET  ║
╠══════════════════════════════════════╣
║  RUN SPEED ........  400  px/s       ║
║  JUMP 1 ...........  -800 px/s       ║
║  JUMP 2 ...........  -700 px/s       ║
║  MAX AIR JUMPS ....  2               ║
║  GRAVITY ..........  3000            ║
║  ANIMATIONS .......  idle · run ·    ║
║                      jump · double   ║
╚══════════════════════════════════════╝
```

| Engine setting | Value |
|---|---|
| Window | 1150 × 672, stretch `canvas_items`, aspect `ignore` |
| Renderer | Mobile |
| Tiles | 16 × 16 pixel atlas |
| Character sprites | 32 × 32 |

---

## 🟠 LEVEL 05 · UNDER THE HOOD

### 🧩 The world (scene tree)

```
main : Node2D
├── 🌍 LevelRoot : Node2D                    (levels/level_1.tscn)
│   ├── TileMapLayer ........ 16×16 terrain tiles
│   ├── 🌸 player : CharacterBody2D
│   │     ├─ AnimatedSprite2D
│   │     ├─ CollisionShape2D
│   │     ├─ Camera2D
│   │     ├─ VisibleOnScreenNotifier2D
│   │     └─ Audio ×2
│   ├── Parallax2D .......... scrolling background
│   └── 🛗 MovingPlatform ×3 . AnimatableBody2D obstacles
└── 🖥️ UI : CanvasLayer
    └── RestartPanel : ColorRect → RestartButton
```

### 🔁 The game loop

```
 🚀 Launch ──▶ 🏃 Play ──▶ 📡 Exit Signal ──▶ ⏸ Pause UI ──▶ 🔄 Reload
 main.tscn     run, jump    player leaves      RestartPanel    reload_current
 loads level   & dodge      the screen         appears         _scene()
```

1. **Launch**: `main.tscn` loads the level and hides the restart panel.
2. **Play**: run, jump and dodge.
3. **Exit signal**: when the hero leaves the screen, `VisibleOnScreenNotifier2D` fires and `player.gd` emits `player_exited`.
4. **Pause UI**: `main.gd` catches the signal, shows `RestartPanel` and pauses the game tree.
5. **Reload**: the button unpauses and reloads the scene.

<details>
<summary><b>🧪 Click to open: the double-jump code</b></summary>

```gdscript
const SPEED = 400.0
const JUMP_VELOCITY = -800.0
const DOUBLE_JUMP_VELOCITY = -700.0
const MAX_JUMPS = 2

func _physics_process(delta: float) -> void:
	if is_on_floor():
		jump_count = 0                      # landed → jumps refilled
	else:
		velocity += get_gravity() * delta   # gravity only in the air

	if Input.is_action_just_pressed("jump") and jump_count < MAX_JUMPS:
		velocity.y = JUMP_VELOCITY if jump_count == 0 else DOUBLE_JUMP_VELOCITY
		jump_count += 1
		jump_sound.play()
```

</details>

<details>
<summary><b>🛗 Click to open: moving platforms (tweak them in the Inspector!)</b></summary>

One reusable scene, used 3 times. Each platform glides back and forth with a looping sine Tween.

| Variable | Default | What it does |
|---|:---:|---|
| `move_offset` | `(50, 0)` | Direction & distance |
| `duration` | `1.5 s` | One-way travel time (lower = faster) |
| `wait_time` | `0.3 s` | Pause at each end |
| `start_delay` | `0.0 s` | Desync platforms from each other |

</details>

### 📁 Project map

```
.
├── project.godot            ⚙️ settings, input map, physics
├── export_presets.cfg       📦 Windows / Web / Android presets
├── icon.svg
├── assets/
│   ├── images/Pink Man/     🌸 hero sprite sheets
│   ├── images/Tilemap/      🧱 Terrain (16x16).png
│   ├── sounds/              🔊 jump.wav
│   └── fonts/               🔤 Square-Black.ttf
├── scenes/
│   ├── main.tscn            🏠 root + Restart UI
│   ├── player.tscn          🌸 the hero
│   ├── moving_platform.tscn 🛗 reusable platform
│   └── levels/level_1.tscn  🌍 level layout
├── scripts/
│   ├── main.gd              🔁 restart flow
│   ├── player.gd            🏃 movement & animations
│   └── moving_platform.gd   ↔️ tween motion
└── docs/                    📸 screenshots & slides
```

---

## 🟤 LEVEL 06 · BUILD IT YOURSELF

### ▶ Run from source

You need **[Godot 4.7.2](https://godotengine.org/download)** (standard version).

```bash
git clone https://github.com/AdityaRaj-io-dev/Pixel-Bound.git
cd Pixel-Bound
```

1. Open Godot → **Import** → select `project.godot`.
2. Click **Import & Edit**.
3. Press **F5**. 🎮

### 📦 Export your own `.exe`

1. In Godot: **Project → Export → Windows Desktop** (preset already included).
2. Turn on **Embed PCK** so you get a single `.exe`.
3. Click **Export Project** and name it `PixelBound.exe`.
4. Zip it as `PixelBound-Windows.zip` and attach it to a GitHub Release.

> Godot needs the **Windows export templates** installed (*Editor → Manage Export Templates*). Presets for **Web** and **Android** are in `export_presets.cfg` too.

---

## ⚫ LEVEL 07 · BOSS FIGHTS (CHALLENGES)

| Boss | Type | How we beat it |
|---|:---:|---|
| ⚡ **Double-Jump Tuning** | Physics | Balanced gravity arcs until both jumps felt responsive |
| 🧱 **Hitbox Alignment** | Collision | Fixed the tile-edge snagging bugs |
| ↔️ **Platform Syncing** | Motion | Calibrated looping Tween delays |
| 🐞 **The Error** | Debugging | Hunted it down with the official Godot docs ([see the video](https://youtu.be/H1wk41aWReY)) |

🏆 **Achievement unlocked: Built a whole game in our 1st semester.**

---

## 🌈 LEVEL 08 · NEXT EXPANSION (v2.0 ROADMAP)

- [ ] 🚩 **Checkpoints**: mid-level respawn flags
- [ ] 🍎 **Collectibles**: apple pickups with a score counter
- [ ] 🌍 **Multi-level flow**: clear goal triggers and new worlds
- [ ] ⏱️ **Compact HUD**: live timer and attempt tracker

---

## 👑 LEVEL 09 · PLAYER SELECT (THE TEAM)

<div align="center">

| | Player | Class | Special ability |
|:---:|---|---|---|
| 👑 | **Yatharth Singh** | **Lead Developer** | Core gameplay engine, GDScript physics, Godot architecture |
| 🐛 | **Aditya Raj** | **Scriptwriter & Tester** | Scripting and bug-hunting |
| 🎨 | **Hanshika Verma** | **Presenter & Researcher** | Presentation and research |
| 📝 | **Ambika** | **Documentation Lead** | Documentation |

**B.Tech CSE · Section B · Hi-Tech Institute of Engineering & Technology (HIET), Powered by Sunstone**

</div>

---

## 🙏 CREDITS

- Engine: [Godot](https://godotengine.org/)
- Hero sprites ("Pink Man"), tileset and backgrounds: **Pixel Adventure** pack by *Pixel Frog*. Please verify the license on the original page.
- UI font: *Square-Black* (`assets/fonts`)
- Sound: `assets/sounds/jump.wav`

---

<div align="center">

### ⭐ Enjoyed the game? Smash that STAR button! ⭐

```
   ╔═══════════════════════════════╗
   ║   THANK YOU FOR PLAYING!      ║
   ║   PRESS  [ANY KEY]  TO REPLAY ║
   ╚═══════════════════════════════╝
```

Made with ❤️ at HIET · Powered by Sunstone

</div>
