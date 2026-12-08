<div align="center">

<!-- Animated Wave Header -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:ff2e93,50:6c2bd9,100:0d1117&height=230&section=header&text=PIXEL%20BOUND&fontSize=72&fontColor=ffffff&animation=fadeIn&fontAlignY=38&desc=2D%20Pixel-Art%20Adventure%20Platformer&descAlignY=63&descSize=18" width="100%" />

<!-- Animated Retro Arcade Typing Text -->
<a href="https://github.com/AdityaRaj-io-dev/Pixel-Bound">
  <img src="https://readme-typing-svg.demolab.com?font=Press+Start+2P&size=15&duration=2400&pause=900&color=FF4B8B&center=true&vCenter=true&width=720&lines=INSERT+COIN...+%F0%9F%95%B9%EF%B8%8F;Jump.+Double-Jump.+Don't+Fall!;Built+with+Godot+4+%26+GDScript;Dodge+Moving+Platforms+%26+Clear+the+Gaps!" alt="Typing Animation" />
</a>

<br>

<!-- Live Dynamic Badges -->
<img src="https://img.shields.io/badge/Godot-4.x-478CBF?style=for-the-badge&logo=godot-engine&logoColor=white" />
<img src="https://img.shields.io/badge/GDScript-Arcade%20Physics-FF2E93?style=for-the-badge&logo=godot-engine&logoColor=white" />
<img src="https://img.shields.io/badge/Windows-10%20%2F%2011-0078D6?style=for-the-badge&logo=windows&logoColor=white" />
<img src="https://img.shields.io/github/repo-size/AdityaRaj-io-dev/Pixel-Bound?style=for-the-badge&color=6c2bd9" />
<a href="https://github.com/AdityaRaj-io-dev/Pixel-Bound/releases">
  <img src="https://img.shields.io/github/downloads/AdityaRaj-io-dev/Pixel-Bound/total?style=for-the-badge&color=2ea44f&label=Downloads" />
</a>
<a href="https://github.com/AdityaRaj-io-dev/Pixel-Bound/stargazers">
  <img src="https://img.shields.io/github/stars/AdityaRaj-io-dev/Pixel-Bound?style=for-the-badge&color=f59e0b" />
</a>

<br><br>

<!-- Quick Navigation Bar -->
<p>
  <a href="#-gameplay-preview"><b>📸 Preview</b></a> &nbsp;•&nbsp;
  <a href="#%EF%B8%8F-download--play-windows"><b>⬇️ Download</b></a> &nbsp;•&nbsp;
  <a href="#-controls"><b>🎮 Controls</b></a> &nbsp;•&nbsp;
  <a href="#-live-game-architecture"><b>⚙️ Architecture</b></a> &nbsp;•&nbsp;
  <a href="#-player-select-the-team"><b>👑 Team</b></a>
</p>

<br>

<!-- Primary CTA Button -->
<a href="https://github.com/AdityaRaj-io-dev/Pixel-Bound/releases">
  <img src="https://img.shields.io/badge/⬇️_PLAY_NOW_(FREE_WINDOWS_BUILD)-2ea44f?style=for-the-badge&logo=windows&logoColor=white" height="38" alt="Download Latest Release" />
</a>

</div>

---

## 🕹️ Press Start

> [!IMPORTANT]
> *"The floor is a suggestion. The sky is a platform. Your second jump is a secret weapon."*

You play as a tiny pink hero trapped in a crisp pixel-art world of red bricks, golden tiles, and moving platforms. The gaps are wide, timing is brutal, and a single jump won't save you. Master the **mid-air double jump** and whatever you do... **don't fall off the screen.**

<div align="center">

| 🎯 The Mission | ⚡ Signature Mechanic | 🎮 Arcade Feel |
| :---: | :---: | :---: |
| Cross wide gaps & reach the goal | Mid-air **Double Jump** | Snappy physics & instant restart |

</div>

---

## 📸 Gameplay Preview

<div align="center">
  <table>
    <tr>
      <td align="center">
        <img src="gameplay.png" alt="Pixel Bound Gameplay" width="800" />
        <br>
        <sub><i>Pixel Bound running live — 16×16 terrain tiles, moving platforms & mid-air physics</i></sub>
      </td>
    </tr>
  </table>
</div>

---

## ⬇️ Download & Play (Windows)

No Godot installation or coding setup required — just download and jump right in:

1. Head over to the **[Releases Page](https://github.com/AdityaRaj-io-dev/Pixel-Bound/releases)**.
2. Under **Assets**, download the latest **`.exe`** (or `.zip`) build.
3. If it's a `.zip`, extract it first, then double-click **`PixelBound.exe`**.

> [!WARNING]
> **Windows SmartScreen Popup?** Because indie student builds aren't digitally signed, Windows may show *"Windows protected your PC"*. Click **More info → Run anyway** to launch safely. Full source code is right here in this repo for complete transparency.

---

## 🎮 Controls

<div align="center">

| Movement | Jump / Double Jump |
| :---: | :---: |
| <kbd>A</kbd> &nbsp;/&nbsp; <kbd>←</kbd> &nbsp;&nbsp; **Move Left** <br><br> <kbd>D</kbd> &nbsp;/&nbsp; <kbd>→</kbd> &nbsp;&nbsp; **Move Right** | <kbd>&nbsp;&nbsp;&nbsp;&nbsp;SPACE&nbsp;&nbsp;&nbsp;&nbsp;</kbd> <br><br> or <kbd>W</kbd> &nbsp;/&nbsp; <kbd>↑</kbd> |

</div>

> [!TIP]
> **Pro Move:** Hit your second jump right at the **peak** of your first jump to clear the widest gaps. Landing on any platform instantly refills both jumps.

---

## 🌸 Hero Character Sheet

<div align="center">

| Stat | Power Meter | Exact Value |
| :--- | :--- | :---: |
| 🏃 **Run Speed** | `████████░░` | `400 px/s` |
| ⬆️ **Primary Jump** | `█████████░` | `-800 px/s` |
| ⚡ **Double Jump** | `████████░░` | `-700 px/s` |
| 🪐 **Gravity Pull** | `██████████` | `3000 px/s²` |
| 🔁 **Max Air Jumps** | `██` | `2 Jumps` |
| 🖥️ **Resolution** | `16:9 Crisp` | `1150 × 672` |

</div>

---

## ⚙️ Live Game Architecture

Here is how **Pixel Bound** runs under the hood in real time:

```mermaid
flowchart LR
    A["🚀 Launch<br/>(main.tscn)"] --> B["🏃 Gameplay<br/>(Run & Double-Jump)"]
    B --> C{"📡 Fell Off<br/>Screen?"}
    C -- "No" --> B
    C -- "Yes (player_exited)" --> D["⏸️ Pause Game Tree<br/>(Show RestartPanel)"]
    D --> E["🔄 Click Restart<br/>(reload_current_scene)"]
    E --> B

    style A fill:#6c2bd9,stroke:#fff,color:#fff
    style B fill:#ff2e93,stroke:#fff,color:#fff
    style C fill:#1f2937,stroke:#ff2e93,color:#fff
    style D fill:#d97706,stroke:#fff,color:#fff
    style E fill:#2ea44f,stroke:#fff,color:#fff
```

<details>
<summary><b>🧩 Click to Inspect: Godot Scene Tree</b></summary>

```text
main (Node2D)
├── 🌍 LevelRoot (levels/level_1.tscn)
│   ├── TileMapLayer ........ 16×16 terrain tiles
│   ├── 🌸 player (CharacterBody2D)
│   │     ├─ AnimatedSprite2D & CollisionShape2D
│   │     ├─ Camera2D & VisibleOnScreenNotifier2D
│   │     └─ AudioStreamPlayer2D (Jump SFX)
│   ├── Parallax2D .......... Scrolling background
│   └── 🛗 MovingPlatform ×3 . AnimatableBody2D obstacles
└── 🖥️ UI (CanvasLayer)
    └── RestartPanel → RestartButton
```

</details>

<details>
<summary><b>🧪 Click to Inspect: Double-Jump GDScript Code</b></summary>

```gdscript
const SPEED = 400.0
const JUMP_VELOCITY = -800.0
const DOUBLE_JUMP_VELOCITY = -700.0
const MAX_JUMPS = 2

func _physics_process(delta: float) -> void:
	if is_on_floor():
		jump_count = 0                      # Landed → refill jumps
	else:
		velocity += get_gravity() * delta   # Apply gravity in mid-air

	if Input.is_action_just_pressed("jump") and jump_count < MAX_JUMPS:
		velocity.y = JUMP_VELOCITY if jump_count == 0 else DOUBLE_JUMP_VELOCITY
		jump_count += 1
		jump_sound.play()
```

</details>

<details>
<summary><b>📁 Click to Inspect: Project Folder Map</b></summary>

```text
Pixel-Bound/
├── project.godot            # Engine settings, input map & physics
├── export_presets.cfg       # Windows / Web / Android export presets
├── assets/
│   ├── images/              # Pink Man sprites & 16×16 terrain tiles
│   ├── sounds/              # jump.wav
│   └── fonts/               # Square-Black.ttf
├── scenes/                  # main, player, moving_platform, level_1
├── scripts/                 # GDScript files
└── docs/                    # Screenshots & presentation slides
```

</details>

<details>
<summary><b>💻 Click to Inspect: Build & Run From Source (Godot 4)</b></summary>

```bash
git clone [https://github.com/AdityaRaj-io-dev/Pixel-Bound.git](https://github.com/AdityaRaj-io-dev/Pixel-Bound.git)
cd Pixel-Bound
```

1. Open **Godot 4** → Click **Import** → Select `project.godot`.
2. Click **Import & Edit**.
3. Press **`F5`** to run the game live.

</details>

---

## ⚔️ Boss Fights (Challenges We Beat)

| Boss Encounter | Category | How We Beat It |
| :--- | :---: | :--- |
| ⚡ **Double-Jump Arc** | `Physics` | Balanced gravity and vertical impulse until mid-air control felt crisp. |
| 🧱 **Tile-Edge Snagging** | `Collision` | Aligned `CollisionShape2D` cleanly with the 16×16 terrain atlas. |
| ↔️ **Platform Syncing** | `Motion` | Used looping sine Tweens with custom `start_delay` offsets. |

---

## 🚀 Next Expansion (v2.0 Roadmap)

- [ ] 🚩 **Checkpoints:** Mid-level respawn flags
- [ ] 🍎 **Collectibles:** Apple pickups with a live score counter
- [ ] 🌍 **Multi-Level Flow:** Goal triggers and brand-new worlds
- [ ] ⏱️ **Speedrun HUD:** Live timer and attempt tracker

---

## 👑 Player Select (The Team)

<div align="center">

| Player | Class | Special Ability |
| :--- | :---: | :--- |
| **Yatharth Singh**([@syatharth753-rgb](https://github.com/syatharth753-rgb)) | 👑 Lead Developer | Core gameplay engine, GDScript physics & Godot architecture |
| **Aditya Raj** ([@AdityaRaj-io-dev](https://github.com/AdityaRaj-io-dev)) | 🐛 Scriptwriter & Tester | Scripting, repo management & bug-hunting |
| **Hanshika Verma** | 🎨 Presenter & Researcher | Project presentation & research |
| **Ambika** | 📝 Documentation Lead | Complete project documentation |


---

## 🙏 Credits

- **Game Engine:** [Godot Engine 4](https://godotengine.org/)
- **Sprites & Tileset:** *Pixel Adventure* pack by Pixel Frog
- **Typography:** Square-Black (`assets/fonts`)

<div align="center">

<br>

### ⭐ Enjoyed playing Pixel Bound? Drop a Star on this repo! ⭐

<!-- Animated Wave Footer -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0d1117,50:6c2bd9,100:ff2e93&height=120&section=footer&text=THANK%20YOU%20FOR%20PLAYING!&fontSize=24&fontColor=ffffff&animation=twinkling&fontAlignY=65" width="100%" />

</div>
