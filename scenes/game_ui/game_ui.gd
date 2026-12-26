extends Control

@onready var moves_label: Label = $MC/HB2/MovesLabel
@onready var panel_container: PanelContainer = $PanelContainer
@onready var level_label: Label = $MC/HB/LevelLabel


var _moves_made: int = 0


func _ready() -> void:
	panel_container.hide()
	level_label.text = GameManager.level_selected


func add_move() -> void:
	_moves_made += 1
	moves_label.text = "%03d" % _moves_made
	

func show_game_over() -> void:
	panel_container.show()
