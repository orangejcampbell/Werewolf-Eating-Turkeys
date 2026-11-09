extends Control

@onready var endLabel: Label = $Label3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if GlobalData.score == 0:
		endLabel.set_text("you\nsuck")


func _on_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Main_menu.tscn")
	Engine.time_scale = 1


func _on_retry_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/world.tscn")
	Engine.time_scale = 1
