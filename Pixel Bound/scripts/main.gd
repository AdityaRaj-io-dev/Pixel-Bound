extends Node2D

@onready var restart_panel: ColorRect = $UI/RestartPanel

func _ready() -> void:
	restart_panel.hide()
	_setup_level()

func _setup_level() -> void:
	# Player ke screen se bahar nikalne ka signal connect karein
	var player = $LevelRoot.get_node_or_null("player")
	if player and player.has_signal("player_exited"):
		player.player_exited.connect(_on_player_exited)


func _on_player_exited() -> void:
	await get_tree().process_frame
	restart_panel.show()
	get_tree().paused = true

func _on_player_died(_body: Node2D) -> void:
	get_tree().call_deferred("reload_current_scene")

func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
