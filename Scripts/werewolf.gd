class_name Werewolf
extends CharacterBody2D

const SPEED = 500.0

var health: int = 60
var healthTimer: float = 0.0

signal health_changed(newHealth: int)

func _ready() -> void:
	health_changed.emit(health)

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("move towards mouse"):
		velocity = get_global_mouse_position() - get_global_position()
	else:
		velocity.x = Input.get_axis("left", "right")
		velocity.y = Input.get_axis("up", "down")
	velocity = velocity.normalized() * SPEED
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
