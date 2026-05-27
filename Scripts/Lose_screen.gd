extends Control

@onready var restart_button: Button = $RestartButton

func _ready() -> void:
	restart_button.pressed.connect(_on_restart_button_pressed)

func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	
	get_tree().reload_current_scene()

@onready var game_over_screen: Control = $"."

func die() -> void:
	print("Character Died!")
	
	if game_over_screen:
		game_over_screen.visible = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		get_tree().paused = true
