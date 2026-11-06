extends Node2D

@onready var image_size: Vector2 = $Sprite2D.texture.get_size()

func _on_top_body_entered(_body: Node2D) -> void:
	position.y -= image_size.y


func _on_bottom_body_entered(_body: Node2D) -> void:
	position.y += image_size.y


func _on_left_body_entered(_body: Node2D) -> void:
	position.x -= image_size.x


func _on_right_body_entered(_body: Node2D) -> void:
	position.x += image_size.x
