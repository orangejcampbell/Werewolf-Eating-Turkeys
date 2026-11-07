extends CharacterBody2D

const SPEED = 500.0

func _physics_process(_delta: float) -> void:
	velocity.x = SPEED * Input.get_axis("left", "right")
	velocity.y = SPEED * Input.get_axis("up", "down")
	move_and_slide()

func _process(_delta: float) -> void:
	look_at(get_global_mouse_position())
