extends Node

@onready var sprite1: Sprite2D = $Femto
@onready var sprite2: Sprite2D = $Jeraldine

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if randf() < 0.001:
		sprite1.hide()
		sprite2.show()
