extends Node

const LEVEL_DATA: String = "res://data/level_data.json"
var _level_data: Dictionary[String, LevelLayout]


func _enter_tree() -> void:
	load_level_data()


func load_level_data() -> void:
	if not FileAccess.file_exists(LEVEL_DATA): return
	
	var file_test: String = FileAccess.get_file_as_string(LEVEL_DATA)
	if file_test.is_empty():
		push_error("Did not find level data!")
		return
	
	var json_data: Dictionary = JSON.parse_string(file_test)
	
	for key in json_data:
		var layout: LevelLayout = LevelLayout.new()
		layout.parse(json_data[key])
		_level_data[key] = layout
