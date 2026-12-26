extends Node

@onready var floors: TileMapLayer = $TileLayers/Floors
@onready var walls: TileMapLayer = $TileLayers/Walls
@onready var target: TileMapLayer = $TileLayers/Target
@onready var boxes: TileMapLayer = $TileLayers/Boxes
@onready var tile_layers: Node2D = $TileLayers
@onready var player: AnimatedSprite2D = $Player
@onready var game_ui: Control = $GameUi


const SOURCE_ID: int = 0
const NO_SOURCE_ID: int = -1
const SOURCE_COORDS: Dictionary[LevelLayout.LayerType, Vector2i] = {
	LevelLayout.LayerType.Floor: Vector2i(4, 0),
	LevelLayout.LayerType.Wall: Vector2i(0, 0),
	LevelLayout.LayerType.Target: Vector2i(3, 0),
	LevelLayout.LayerType.Box: Vector2i(1, 0),
	LevelLayout.LayerType.TargetBox: Vector2i(2, 0)
}

var player_tile: Vector2i = Vector2i.ZERO
var game_over: bool = false


func get_input_direction() -> Vector2i:
	var move_direction: Vector2i = Vector2i.ZERO
	
	if game_over: return move_direction
	
	if Input.is_action_just_pressed("ui_right"):
		move_direction = Vector2i.RIGHT
		player.play("right")
	if Input.is_action_just_pressed("ui_left"):
		move_direction = Vector2i.LEFT
		player.play("left")
	if Input.is_action_just_pressed("ui_up"):
		move_direction = Vector2i.UP
		player.play("up")
	if Input.is_action_just_pressed("ui_down"):
		move_direction = Vector2i.DOWN
		player.play("down")
	
	return move_direction


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		GameManager.load_main()
	elif event.is_action_pressed("reload"):
		get_tree().reload_current_scene()
	else:
		move_player(get_input_direction())


func _ready() -> void:
	setup_level()
	

func check_game_state() -> void:
	for t in target.get_used_cells():
		if not cell_is_box(t): return
	
	game_over = true
	game_ui.show_game_over()
	

func cell_is_wall(cell: Vector2i) -> bool:
	return walls.get_cell_source_id(cell) != NO_SOURCE_ID


func cell_is_box(cell: Vector2i) -> bool:
	return boxes.get_cell_source_id(cell) != NO_SOURCE_ID


func cell_is_empty(cell: Vector2i) -> bool:
	return !cell_is_box(cell) and !cell_is_wall(cell)
	
	
func box_can_move(box_cell: Vector2i, direction: Vector2i) -> bool:
	return cell_is_empty(box_cell + direction)


func move_box(box_cell: Vector2i, direction: Vector2i) -> void:
	var dest: Vector2i = box_cell + direction
	boxes.erase_cell(box_cell)
	
	var layer_type: LevelLayout.LayerType = LevelLayout.LayerType.Box
	
	if dest in target.get_used_cells():
		layer_type = LevelLayout.LayerType.TargetBox
	
	boxes.set_cell(dest, SOURCE_ID, SOURCE_COORDS[layer_type])


func move_player(direction: Vector2i) -> void:
	if direction == Vector2i.ZERO: return
	var destination: Vector2i = direction + player_tile
	
	if cell_is_wall(destination): return
	
	if cell_is_box(destination) and !box_can_move(destination, direction): return
	
	if cell_is_box(destination): move_box(destination, direction)
	
	place_player(destination)
	game_ui.add_move()
	check_game_state()


func clear_all_tiles() -> void:
	for tl in tile_layers.get_children():
		if tl is TileMapLayer: tl.clear()
	
	
func setup_layer(lt: LevelLayout.LayerType, map: TileMapLayer, layout: LevelLayout) -> void:
	var tiles: Array[Vector2i] = layout.get_tiles_for_layer(lt)
	for tc in tiles:
		map.set_cell(tc, SOURCE_ID, SOURCE_COORDS[lt])


func center_map() -> void:
	var map_middle: Vector2i = floors.get_used_rect().get_center()
	var map_local: Vector2 = floors.to_global(floors.map_to_local(map_middle))
	tile_layers.position = floors.get_viewport_rect().get_center() - map_local
	
	
func place_player(position: Vector2i) -> void:
	player.global_position = floors.to_global(floors.map_to_local(position))
	player_tile = position


func setup_level() -> void:
	clear_all_tiles()
	var level_layout: LevelLayout = LevelData.get_level_data(GameManager.level_selected)
	
	setup_layer(LevelLayout.LayerType.Floor, floors, level_layout)
	setup_layer(LevelLayout.LayerType.Wall, walls, level_layout)
	setup_layer(LevelLayout.LayerType.Target, target, level_layout)
	setup_layer(LevelLayout.LayerType.Box, boxes, level_layout)
	setup_layer(LevelLayout.LayerType.TargetBox, boxes, level_layout)
	
	center_map()
	place_player(level_layout.player_start)
	
