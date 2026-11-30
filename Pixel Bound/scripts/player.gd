extends CharacterBody2D
signal player_exited

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump_sound: AudioStreamPlayer2D = $jump
@onready var doraemon_sound: AudioStreamPlayer2D = $doraemon


const SPEED = 400.0
const JUMP_VELOCITY = -800.0
const DOUBLE_JUMP_VELOCITY = -700.0 # Second jump thoda halka ya same (-800.0) rakh sakte hain
const MAX_JUMPS = 2

var jump_count: int = 0

func _physics_process(delta: float) -> void:
	# 1. Floor check aur jump counter reset
	if is_on_floor():
		jump_count = 0
	else:
		# Gravity apply karein jab player hawa mein ho
		velocity += get_gravity() * delta

	# 2. Handle Jump & Double Jump
	if Input.is_action_just_pressed("jump") and jump_count < MAX_JUMPS:
		if jump_count == 0:
			velocity.y = JUMP_VELOCITY
		else:
			velocity.y = DOUBLE_JUMP_VELOCITY
		
		jump_count += 1
		jump_sound.play()

	# 3. Horizontal Movement
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	doraemon_sound.play()

	# 4. Sprite Flip & Animations
	if direction > 0:
		animated_sprite_2d.flip_h = false
	elif direction < 0:
		animated_sprite_2d.flip_h = true

	if not is_on_floor():
		# Agar SpriteFrames mein "double_jump" animation hai toh 2nd jump par woh chalegi
		if jump_count == 2 and animated_sprite_2d.sprite_frames.has_animation("double_jump"):
			animated_sprite_2d.play("double_jump")
		else:
			animated_sprite_2d.play("jump")
	elif abs(velocity.x) > 1.0:
		animated_sprite_2d.play("run")
	else:
		animated_sprite_2d.play("idle")
		
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	player_exited.emit()
	queue_free()
