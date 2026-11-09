extends Node2D

@onready var werewolf: CharacterBody2D = %Werewolf
var chickenProgress: float = 0.0
var turkeyProgress: float = 0.0
var bombTurkeyProgress: float = 0.0

@export var maxChickensPerSecond: float = 5.0
@export var maxTurkeysPerSecond: float = 1.0
@export var maxBombTurkeysPerSecond: float = 1.0
@export var minSpawnDistance: Vector2 = Vector2(800.0, 400.0)
@export var maxSpawnDistance: Vector2 = Vector2(1000.0, 600.0)
@onready var PauseMenu = %Werewolf/Camera2D/Pausemenu
var Paused = false

func _process(delta: float) -> void:
	# spawning
	turkeyProgress += randf() * delta * maxTurkeysPerSecond
	chickenProgress += randf() * delta * maxChickensPerSecond
	bombTurkeyProgress += randf() * delta * maxBombTurkeysPerSecond
	while turkeyProgress >= 1.0:
		spawn(preload("res://Scenes/turkey.tscn")).target = werewolf
		turkeyProgress -= 1.0
	while chickenProgress >= 1.0:
		spawn(preload("res://Scenes/Chicken.tscn"))
		chickenProgress -= 1.0
	while bombTurkeyProgress >= 1.0:
		spawn(preload("res://Scenes/bomb_turkey.tscn")).target = werewolf
		bombTurkeyProgress -= 1.0
	if Input.is_action_just_pressed("Pause"):
		pause_menu()

func spawn(bird: PackedScene) -> Node2D:
	var newBird: Node2D = bird.instantiate()
	var werewolfPosition = werewolf.get_position()
	match randi_range(0, 3):
		0:
			newBird.set_position(werewolfPosition + Vector2(
				randf_range(minSpawnDistance.x, maxSpawnDistance.x),
				randf_range(-maxSpawnDistance.y, maxSpawnDistance.y)
			))
		1:
			newBird.set_position(werewolfPosition + Vector2(
				randf_range(-maxSpawnDistance.x, -minSpawnDistance.x),
				randf_range(-maxSpawnDistance.y, maxSpawnDistance.y)
			))
		2:
			newBird.set_position(werewolfPosition + Vector2(
				randf_range(-maxSpawnDistance.x, maxSpawnDistance.x),
				randf_range(minSpawnDistance.y, maxSpawnDistance.y)
			))
		3:
			newBird.set_position(werewolfPosition + Vector2(
				randf_range(-maxSpawnDistance.x, maxSpawnDistance.x),
				randf_range(-maxSpawnDistance.y, -minSpawnDistance.y)
			))
	add_child(newBird)
	return newBird



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalData.world = self
	GlobalData.score = 0

		
func pause_menu():
	if Paused:
		PauseMenu.hide()
		Engine.time_scale = 1
	else:
		PauseMenu.show()
		Engine.time_scale = 0
		
	Paused = !Paused
