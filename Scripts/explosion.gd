extends Node3D

signal explosion_finished
@onready var debris = $Debris
@onready var fire = $Fire
@onready var smoke = $Smoke
@onready var sound = $ExplosionSound

signal exploded(damage_amount: int)
@export var explosion_damage: int = 40

func _ready() -> void:
	pass

func explode():
	if $"../../RigidBody3D/MeshInstance3D":
		$"../../RigidBody3D/MeshInstance3D".queue_free()
		
	debris.emitting = true
	fire.emitting = true
	smoke.emitting = true
	sound.play()
	
	var targets = $Area3D.get_overlapping_areas()
	
	for target in targets:
		if target.has_method("take_damage"):
			target.take_damage(explosion_damage)
	
	await get_tree().create_timer(2.0).timeout
	
	explosion_finished.emit()
	queue_free()
