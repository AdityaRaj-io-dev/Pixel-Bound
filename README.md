<div align="center">

<!-- Animated Wave Header -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:ff4b8b,50:7b2ff7,100:1a1b27&height=210&section=header&text=PIXEL%20BOUND&fontSize=68&fontColor=ffffff&animation=fadeIn&fontAlignY=38&desc=2D%20Pixel-Art%20Adventure%20Platformer&descAlignY=62&descSize=18" width="100%" />

<!-- Animated Retro Typing Text -->
<a href="https://github.com/AdityaRaj-io-dev/Pixel-Bound">
  <img src="https://readme-typing-svg.demolab.com?font=Press+Start+2P&size=15&duration=2500&pause=1000&color=FF69B4&center=true&vCenter=true&width=680&lines=Jump.+Double-Jump.+Don't+Fall!;Built+with+Godot+4+%26+GDScript;Dodge+Moving+Platforms+%26+Clear+the+Gaps!" alt="Typing SVG" />
</a>

<br>

<!-- Tech & Download Badges -->
<img src="https://img.shields.io/badge/Godot-4.x-478CBF?style=for-the-badge&logo=godot-engine&logoColor=white" />
<img src="https://img.shields.io/badge/Language-GDScript-FF69B4?style=for-the-badge&logo=godot-engine&logoColor=white" />
<img src="https://img.shields.io/badge/Platform-Windows%2010%2F11-0078D6?style=for-the-badge&logo=windows&logoColor=white" />
<a href="https://github.com/AdityaRaj-io-dev/Pixel-Bound/releases">
  <img src="https://img.shields.io/github/v/release/AdityaRaj-io-dev/Pixel-Bound?style=for-the-badge&color=2ea44f&label=Download%20Game" />
</a>

<br><br>

🎓 **Innovation & Design Thinking Lab** · B.Tech CSE (Sec B) · **HIET Ghaziabad** (Powered by Sunstone)

<br>

[![Play Now](https://img.shields.io/badge/⬇️_DOWNLOAD_LATEST_RELEASE-2ea44f?style=for-the-badge)](https://github.com/AdityaRaj-io-dev/Pixel-Bound/releases)

</div>

---

## 🕹️ Press Start

> *"The floor is a suggestion. The sky is a platform. Your second jump is a secret weapon."*

You play as a tiny pink hero navigating a world of red bricks, golden tiles, and moving platforms. The gaps are wide, timing is everything, and one jump is never enough. Master the **mid-air double jump** and whatever you do... **don't fall off the screen.**

| 🎯 Mission | ⚡ Special Move | 🎮 Feel |
| :--- | :--- | :--- |
| Cross wide gaps & reach the goal | Mid-air double jump | Crisp, fast arcade timing |

---

## ⬇️ Download & Play (Windows)

No Godot installation needed — just download and play!

1. Go to the **[Releases Page](https://github.com/AdityaRaj-io-dev/Pixel-Bound/releases)**.
2. Download the latest **`.exe`** (or `.zip`) file under **Assets**.
3. If it's a `.zip`, extract it first, then double-click **`PixelBound.exe`**.

> **Note:** Windows SmartScreen may show *"Windows protected your PC"* because indie builds aren't digitally signed. Click **More info → Run anyway** to play.

---

## 🎮 Controls

| Action | Keys |
| :--- | :--- |
| ⬅️ **Move Left** | `A` or `←` |
| ➡️ **Move Right** | `D` or `→` |
| ⬆️ **Jump / Double Jump** | `SPACE`, `W`, or `↑` |

**Pro Tip:** Trigger your second jump right at the peak of the first jump to clear the widest gaps. Landing automatically refills both jumps.

---

## 🌸 Hero Stats & Physics

```text
╔══════════════════════════════════════╗
║   🌸  PINK HERO  ·  CHARACTER SHEET  ║
╠══════════════════════════════════════╣
║  RUN SPEED ........  400  px/s       ║
║  JUMP 1 ...........  -800 px/s       ║
║  JUMP 2 ...........  -700 px/s       ║
║  MAX AIR JUMPS ....  2               ║
║  GRAVITY ..........  3000            ║
║  RESOLUTION .......  1150 × 672      ║
║  TILES / SPRITES ..  16×16 / 32×32   ║
╚══════════════════════════════════════╝
```

---

## 🛠️ Under the Hood

Click below to explore the architecture, double-jump physics, and project structure:

<details>
<summary><b>🧩 Game Loop & Scene Tree</b></summary>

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

**Loop:** `Launch` ➔ `Play` ➔ `Exit Screen Signal` ➔ `Pause & Show Restart UI` ➔ `Reload Scene`

</details>

<details>
<summary><b>🧪 Double-Jump GDScript Code</b></summary>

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
<summary><b>📁 Project Structure</b></summary>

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
<summary><b>💻 Run From Source (Godot 4)</b></summary>

```bash
git clone [https://github.com/AdityaRaj-io-dev/Pixel-Bound.git](https://github.com/AdityaRaj-io-dev/Pixel-Bound.git)
cd Pixel-Bound
```

1. Open **Godot 4** → Click **Import** → Select `project.godot`.
2. Click **Import & Edit**.
3. Press **`F5`** to run the game.

</details>

---

## ⚔️ Challenges We Beat

| Challenge | What We Fixed |
| :--- | :--- |
| ⚡ **Double-Jump Feel** | Tuned gravity and jump velocities until mid-air control felt snappy. |
| 🧱 **Hitbox Snagging** | Aligned collision shapes cleanly with 16×16 terrain tiles. |
| ↔️ **Platform Syncing** | Used looping sine Tweens with custom delays for smooth motion. |

---

## 🚀 v2.0 Roadmap

- [ ] 🚩 **Checkpoints:** Mid-level respawn flags
- [ ] 🍎 **Collectibles:** Apple pickups with a live score counter
- [ ] 🌍 **Multi-Level Flow:** Goal triggers and new worlds
- [ ] ⏱️ **Compact HUD:** Speedrun timer and attempt counter

---

## 👑 The Team

<div align="center">

| Member | Role | Focus |
| :--- | :--- | :--- |
| **Yatharth Singh** | 👑 Lead Developer | Gameplay engine, GDScript physics & Godot architecture |
| **Aditya Raj** | 🐛 Scriptwriter & Tester | Scripting & bug-hunting |
| **Hanshika Verma** | 🎨 Presenter & Researcher | Presentation & research |
| **Ambika** | 📝 Documentation Lead | Project documentation |

</div>

---

## 🙏 Credits

- **Engine:** [Godot Engine](https://godotengine.org/)
- **Art Assets:** *Pixel Adventure* pack by Pixel Frog
- **Font:** Square-Black (`assets/fonts`)

<div align="center">

⭐ **Enjoyed the game? Give this repo a Star!** ⭐

<!-- Animated Wave Footer -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:1a1b27,50:7b2ff7,100:ff4b8b&height=110&section=footer&text=THANK%20YOU%20FOR%20PLAYING!&fontSize=22&fontColor=ffffff&animation=twinkling&fontAlignY=65" width="100%" />

</div>
