extends Node3D

var can_put := true

@onready var timer: Timer = $Timer
@onready var cooldown_bar: TextureProgressBar = $"../../../../CanvasLayer/TextureProgressBar"

var bullet_scene: PackedScene = preload("res://Scenes/egg.tscn")

func _ready() -> void:
	if cooldown_bar:
		cooldown_bar.value = 100


func _process(_delta: float) -> void:
	if cooldown_bar and timer and not timer.is_stopped():
		cooldown_bar.value = 100 - ((timer.time_left / timer.wait_time) * 100)
	else:
		if cooldown_bar:
			cooldown_bar.value = 100  


func summon_egg():
	var egg_inst = bullet_scene.instantiate()
	get_tree().current_scene.add_child(egg_inst)
	egg_inst.global_position = global_position


func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("put_egg"):
		if can_put == true and bullet_scene != null:
			summon_egg()
			can_put = false
			$Timer.start()


func _on_timer_timeout() -> void:
	can_put = true
