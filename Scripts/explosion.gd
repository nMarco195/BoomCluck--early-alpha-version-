extends Node3D

signal explosion_finished
@onready var debris = $Debris
@onready var fire = $Fire
@onready var smoke = $Smoke
@onready var sound = $ExplosionSound

@export var explosion_damage: int = 40


@export var shake_intensity: float = 0.6  
@export var shake_duration: float = 0.4  

func _ready() -> void:
	pass

func explode():
	if $"../../RigidBody3D/MeshInstance3D":
		$"../../RigidBody3D/MeshInstance3D".queue_free()
		
	debris.emitting = true
	fire.emitting = true
	smoke.emitting = true
	sound.play()
	
	var camera = get_viewport().get_camera_3d()
	if camera:
		_apply_camera_shake(camera)
	
	var targets = $Area3D.get_overlapping_areas()
	
	for target in targets:
		if target.has_method("take_damage"):
			target.take_damage(explosion_damage)
	
	await get_tree().create_timer(2.0).timeout
	
	explosion_finished.emit()
	queue_free()

func _apply_camera_shake(camera: Camera3D):
	var elapsed_time = 0.0
	
	while elapsed_time < shake_duration:
		var delta = get_process_delta_time()
		elapsed_time += delta
		
		var current_strength = lerp(shake_intensity, 0.0, elapsed_time / shake_duration)
		
		camera.h_offset = randf_range(-current_strength, current_strength)
		camera.v_offset = randf_range(-current_strength, current_strength)
		
		await get_tree().process_frame
	
	camera.h_offset = 0.0
	camera.v_offset = 0.0
