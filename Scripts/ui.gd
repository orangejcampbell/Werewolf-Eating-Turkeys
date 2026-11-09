extends Control

@onready var scoreLabel: Label = $Panel/Score
@onready var healthLabel: Label = $Panel2/Health

func update(health: int) -> void:
	scoreLabel.set_text(str(GlobalData.score))
	healthLabel.set_text(str(health))
