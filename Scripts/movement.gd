extends Node3D

@export_group("Camera")
@export_range(0.0, 1.0) var mouse_sensitivity := 0.15

@export_group("Movement")
@export var SPEED := 5.0
@export var acceleration := 30.0 
@export var rotation_speed := 8.0 

@onready var _camera_pivot: Node3D = $CharacterBody3D/CameraPivot
@onready var _camera: Camera3D = $CharacterBody3D/CameraPivot/Camera3D 
@onready var player_mesh: Node3D = $CharacterBody3D/chicken_with_model
@onready var animation_player: AnimationPlayer = $CharacterBody3D/chicken_with_model/AnimationPlayer

var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

var _camera_input_direction := Vector2.ZERO

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("left_click"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _unhandled_input(event: InputEvent) -> void:
	var is_camera_motion := (
		event is InputEventMouseMotion and
		Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED
	)
	
	if is_camera_motion:
		_camera_input_direction = event.relative * mouse_sensitivity

func _physics_process(delta: float) -> void:
	if _camera_input_direction != Vector2.ZERO:
		_camera_pivot.rotation.y -= deg_to_rad(_camera_input_direction.x)
		
		_camera_input_direction = Vector2.ZERO

	var raw_input := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	var camera_basis := _camera.global_basis
	var forward := Vector3(camera_basis.z.x, 0, camera_basis.z.z).normalized()
	var right := Vector3(camera_basis.x.x, 0, camera_basis.x.z).normalized()
	
	var move_direction := (right * raw_input.x) + (forward * raw_input.y)
	move_direction = move_direction.normalized()

	var player := $CharacterBody3D as CharacterBody3D
	
	if player:
		if not player.is_on_floor():
			player.velocity.y -= gravity * delta
		else:
			if player.velocity.y < 0:
				player.velocity.y = -0.1 

		if move_direction != Vector3.ZERO:
			var target_angle := atan2(-move_direction.x, -move_direction.z) + PI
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
