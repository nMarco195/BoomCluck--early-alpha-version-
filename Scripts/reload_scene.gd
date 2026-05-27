extends Control 

@onready var restart_button: Button =  $"."



	
	


func _on_button_down() -> void:
	$"../../..".paused = false
	$"../../..".reload_current_scene()
