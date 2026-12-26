extends Node

const DATA_PATH: String = "user://sokoban.json"
const DEFAULT_SCORE: int = 99999

var level_scores: Dictionary


func _enter_tree() -> void:
	load_scores()


func get_level_best(level_number: String) -> int:
	return level_scores.get(level_number, DEFAULT_SCORE)


func get_level_best_string(level_number: String) -> String:
	var score: int = get_level_best(level_number)
	
	if score == DEFAULT_SCORE: return "---"
	return "%03d" % score


func level_completed(level_number: String, score: int) -> void:
	if get_level_best(level_number) > score:
		level_scores[level_number] = score
		save_scores()


func load_scores() -> void:
	if not FileAccess.file_exists(DATA_PATH): 
		push_error("Failed to save scores")
		return
		
	var file_test: String = FileAccess.get_file_as_string(DATA_PATH)
	if file_test.is_empty():
		push_error("Did not find level data!")
		return
	
	level_scores = JSON.parse_string(file_test)
	

func save_scores() -> void:
	var file: FileAccess = FileAccess.open(DATA_PATH, FileAccess.WRITE)
	if file == null:
		push_error("Failed to save scores")
		return
	
	file.store_string(JSON.stringify(level_scores))
