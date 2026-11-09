extends CharacterBody2D

@export var speed: float = 60.0

var movement_direction: Vector2 = Vector2.ZERO

@export var target: Werewolf = null
@onready var direction_timer: Timer = $DirectionChangeTimer
@onready var sfx: AudioStreamPlayer = $AudioStreamPlayer
@onready var hitbox1: CollisionShape2D = $CollisionShape2D
@onready var hitbox2: CollisionShape2D = $Area2D/CollisionShape2D

const DESPAWN_DIST = 2000.0

func _ready() -> void:
	randomize()
	pick_new_direction()
	direction_timer.timeout.connect(_on_direction_timer_timeout)

func _physics_process(_delta: float) -> void:
	velocity = movement_direction * speed
	move_and_slide()

func pick_new_direction() -> void:
	# Pick a random 2D direction (up, down, left, right, or diagonal)
	movement_direction = Vector2(randf_range(-1, 1), randf_range(-1, 1)).normalized()
	
	# Optional: If you want 4-directional movement instead of smooth 360 degrees:
	# var directions = [Vector2.UP, Vector2.DOWN, Vector2.LEFT, Vector2.RIGHT]
	# movement_direction = directions.pick_random()

func _on_direction_timer_timeout() -> void:
	# Randomly decide whether to keep moving or pause (idle) for a moment
	if target != null and (get_global_position() - target.get_global_position()).length() >= DESPAWN_DIST:
		queue_free()
	elif randf() < 0.2: # 20% chance to stop
		movement_direction = Vector2.ZERO
	else:
		pick_new_direction()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Werewolf:
		body.eat(3, 1)
		hide()
		hitbox1.set_deferred("disabled", true)
		hitbox2.set_deferred("disabled", true)
		sfx.play()
	#print("aaaaaaaa im being ieatean")


func _on_audio_stream_player_finished() -> void:
	queue_free()
