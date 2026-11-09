extends CharacterBody2D

@export var target: Werewolf = null

@onready var hitbox1: CollisionShape2D = $CollisionShape2D
@onready var hitbox2: CollisionShape2D = $Area2D/CollisionShape2D
@onready var sfx: AudioStreamPlayer = $AudioStreamPlayer

const SPEED = 100.0
const DESPAWN_DIST = 2000.0
const DETECT_DIST = 500.0

var movement_direction: Vector2 = Vector2.ZERO
var player_found: bool = false

func _ready() -> void:
	pick_new_direction()


func _physics_process(_delta: float) -> void:
	var direction: Vector2 = movement_direction
	if player_found and target != null:
		direction = target.get_global_position() - get_global_position()
	set_velocity(direction.normalized() * SPEED)

	move_and_slide()
	if direction.length() >= DESPAWN_DIST:
		queue_free()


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
	elif target != null and (get_global_position() - target.get_global_position()).length() <= DETECT_DIST:
		player_found = true
	elif randf() < 0.2: # 20% chance to stop
		movement_direction = Vector2.ZERO
	else:
		pick_new_direction()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Werewolf:
		body.eat(-30, 0)
		hide()
		hitbox1.set_deferred("disabled", true)
		hitbox2.set_deferred("disabled", true)
		sfx.play()
	#print("aaaaaaaa im being ieatean")


func _on_audio_stream_player_finished() -> void:
	queue_free()
