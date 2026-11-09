extends CharacterBody2D

@export var target: Werewolf = null

@onready var hitbox1: CollisionShape2D = $CollisionShape2D
@onready var hitbox2: CollisionShape2D = $Area2D/CollisionShape2D
@onready var sfx: AudioStreamPlayer = $AudioStreamPlayer

const SPEED = 100.0
const DESPAWN_DIST = 2000.0

func _physics_process(_delta: float) -> void:
	var direction: Vector2 = Vector2.ZERO
	if target != null:
		direction = get_global_position() - target.get_global_position()
		set_velocity(direction.normalized() * SPEED)

	move_and_slide()
	if direction.length() >= DESPAWN_DIST:
		queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Werewolf:
		body.eat(10, 5)
		hide()
		hitbox1.set_deferred("disabled", true)
		hitbox2.set_deferred("disabled", true)
		sfx.play()
	#print("aaaaaaaa im being ieatean")


func _on_audio_stream_player_finished() -> void:
	queue_free()
