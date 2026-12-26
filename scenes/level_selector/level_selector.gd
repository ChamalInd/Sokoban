extends Control

const LEVEL_BUTTON = preload("res://scenes/level_button/level_button.tscn")
@onready var grid_container: GridContainer = $MC/VB/GridContainer


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		GameManager.load_level("1")


func _ready() -> void:
	var level_names = LevelData.get_level_names()
	
	for level in level_names:
		var lvl_btn: Button = LEVEL_BUTTON.instantiate()
		lvl_btn.text = level
		grid_container.add_child(lvl_btn)
