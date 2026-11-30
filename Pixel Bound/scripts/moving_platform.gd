extends AnimatableBody2D

@export var move_offset: Vector2 = Vector2(50, 0) # Direction aur distance (x = left/right, y = up/down)
@export var duration: float = 1.5 # Ek taraf jaane ka time (kam value = fast speed)
@export var wait_time: float = 0.3 # Kinare par rukne ka pause
@export var start_delay: float = 0.0 # Shuru hone se pehle ka delay (sync todne ke liye)

func _ready() -> void:
	if start_delay > 0.0:
		await get_tree().create_timer(start_delay).timeout
	start_movement()

func start_movement() -> void:
	var start_pos := position
	var target_pos := position + move_offset
	
	var tween := create_tween().set_loops()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	
	tween.tween_property(self, "position", target_pos, duration).set_delay(wait_time)
	tween.tween_property(self, "position", start_pos, duration).set_delay(wait_time)
