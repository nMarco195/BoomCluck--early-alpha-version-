extends Area3D

@onready var hp_bar = $"../../../CanvasLayer/HealthBar"

var health : int = 100:
	set(value):
		health = clamp(value, 0, 100)
		if hp_bar:
			hp_bar.value = health

func _ready() -> void:
	health = 150
	print(health)



func take_damage(amount: int) -> void:
	health -= amount
	print("Current Health: ", health)
	if health <= 0:
		die()
		
func die() -> void:
	$"../../../CanvasLayer/GameOverScreen".die()
