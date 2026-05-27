extends Node3D

@export_group("Movement")
@export var SPEED := 5.0
@export var acceleration := 30.0 
@export var rotation_speed := 8.0 

@export_group("Dynamic Camera")
@export var camera_smooth_speed := 4.0 

@export var camera_offset := Vector3(0.0, 0.2, 0.0) 

@onready var player: CharacterBody3D = $CharacterBody3D
@onready var _camera_pivot: Node3D = $"../CameraPivot"
@onready var player_mesh: Node3D = $CharacterBody3D/chicken_with_model
@onready var animation_player: AnimationPlayer = $CharacterBody3D/chicken_with_model/AnimationPlayer

var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")


func _ready() -> void:
	add_to_group("camera_pivot")
	
	

func _physics_process(delta: float) -> void:
	if player and _camera_pivot:
		var target_position := player.global_position + camera_offset
		
		_camera_pivot.global_position = _camera_pivot.global_position.lerp(target_position, camera_smooth_speed * delta)

	var raw_input := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var move_direction := Vector3(-raw_input.x, 0, -raw_input.y).normalized()
	
	if player:
		if not player.is_on_floor():
			player.velocity.y -= gravity * delta
		else:
			if player.velocity.y < 0:
				player.velocity.y = -0.1 

		if move_direction != Vector3.ZERO:
			var target_angle := atan2(move_direction.x, move_direction.z)
			player_mesh.rotation.y = lerp_angle(player_mesh.rotation.y, target_angle, rotation_speed * delta)
			
			if player.is_on_floor() and animation_player and animation_player.current_animation != "Run":
				animation_player.play("Run", 0.2)
		else:
			if player.is_on_floor() and animation_player and animation_player.current_animation != "Idle":
				animation_player.play("Idle", 0.2)
				
		if not player.is_on_floor() and animation_player and animation_player.current_animation == "Run":
			animation_player.play("Idle", 0.3)

		var target_velocity = move_direction * SPEED
		player.velocity.x = move_toward(player.velocity.x, target_velocity.x, acceleration * delta)
		player.velocity.z = move_toward(player.velocity.z, target_velocity.z, acceleration * delta)
		
		player.move_and_slide()
		
