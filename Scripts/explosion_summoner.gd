extends Node3D

@onready var timer = $Timer
@onready var egg = $".."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


var explosion_scene: PackedScene = preload("res://Scenes/egg.tscn")

func _on_timer_timeout() -> void:
	$"../RigidBody3D/Explosion".explode()


	
func _on_explosion_explosion_finished() -> void:
	egg.queue_free()
