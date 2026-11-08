class_name Werewolf
extends CharacterBody2D

const SPEED = 500.0

var health: int = 60
var healthTimer: float = 0.0

signal health_changed(newHealth: int)

func _physics_process(delta: float) -> void:
	velocity.x = SPEED * Input.get_axis("left", "right")
	velocity.y = SPEED * Input.get_axis("up", "down")
	move_and_slide()
	
	healthTimer += delta
	if healthTimer > 1.0:
		@warning_ignore("narrowing_conversion")
		var healthLoss: int = healthTimer
		health -= healthLoss
		healthTimer -= healthLoss
		health_changed.emit(health)

func eat(healthGain: int, scoreGain: int) -> void:
	health += healthGain
	GlobalData.score += scoreGain
	health_changed.emit(health)
