extends Node2D

@onready var top: Area2D = $top
@onready var bottom: Area2D = $bottom
@onready var left: Area2D = $left
@onready var right: Area2D = $right
@onready var sprite2d: Sprite2D = $Sprite2D
var image_size: Vector2


func _ready() -> void:
	image_size = sprite2d.texture.get_size()
	
	top.find_child("CollisionShape2D").get_shape().set_size(image_size)
	top.position.y = -image_size.y
	bottom.position.y = image_size.y
	left.position.x = -image_size.x
	right.position.x = image_size.x
	
	for v in [
		Vector2(-1, -1),
		Vector2(-1, 0),
		Vector2(-1, 1),
		Vector2(0, -1),
		Vector2(0, 1),
		Vector2(1, -1),
		Vector2(1, 0),
		Vector2(1, 1),
	]:
		var newSprite: Sprite2D = sprite2d.duplicate()
		newSprite.set_position(sprite2d.get_position() + image_size * v)
		sprite2d.add_sibling(newSprite)


func _on_top_body_entered(_body: Node2D) -> void:
	position.y -= image_size.y


func _on_bottom_body_entered(_body: Node2D) -> void:
	position.y += image_size.y


func _on_left_body_entered(_body: Node2D) -> void:
	position.x -= image_size.x


func _on_right_body_entered(_body: Node2D) -> void:
	position.x += image_size.x
