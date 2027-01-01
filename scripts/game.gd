extends Node2D
@onready var game_map = $game_map
@onready var path = $path
@onready var start = $Player

var astar_grid: AStarGrid2D
var start_cell: Vector2i
var end_cell: Vector2i
var tree_tile: bool = false
var targeted_tree: TreeTile
var player_moving = false
var tree_dic: Dictionary[Vector2i, TreeTile]
var floor_grid: Vector2i = Vector2i(0, 1)

signal playerMove(path: Array[Vector2i])


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_init_grid()
	_update_grid_from_tilemap()
	find_path()
	_init_tree()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _init_grid():
	astar_grid = AStarGrid2D.new()
	astar_grid.size = game_map.get_used_rect().size
	astar_grid.cell_size = game_map.tile_set.tile_size
	astar_grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_NEVER
	astar_grid.update()
	
func _init_tree():
	for i in range(astar_grid.size.x):
		for j in range(astar_grid.size.y):
			var id = Vector2i(i, j)
			if game_map.get_cell_source_id(id) >= 0:
				var tile_type = game_map.get_cell_tile_data(id).get_custom_data('tile_type')
				if tile_type == 'tree':
					tree_dic[id] = create_tree(id, tree1)
	
	
func _update_grid_from_tilemap() -> void:
	for i in range(astar_grid.size.x):
		for j in range(astar_grid.size.y):
			var id = Vector2i(i, j)
			# If game_map does not have a cell source id >= 0
			# then we're looking at an invalid location
			if game_map.get_cell_source_id(id) >= 0:
				var tile_type = game_map.get_cell_tile_data(id).get_custom_data('tile_type')
				astar_grid.set_point_solid(id, tile_type == 'tree')
				
				
			# If looking at a location outside of the game map,
			# default to marking the cell solid so the player can't navigate
			# outside of the game map.
			# Shouldn't be an issue in this demo since grid size comes from map size
			# but something to keep in mind.
			else:
				astar_grid.set_point_solid(Vector2i(i, j), true)

func find_path():
	path.clear()
	if player_moving:
		return
	
	var id_path = get_aPath()
	id_path.pop_front()
	for i in range(id_path.size()):
		if i < id_path.size() - 1:
			path.set_cell(id_path[i], 1, Vector2(0, 0))
		else:
			if tree_tile:
				path.set_cell(id_path[i], 0, Vector2(0, 0))
				tree_tile = false
			else:
				path.set_cell(id_path[i], 1, Vector2(0, 0)) 
			
	
func get_aPath() -> Array[Vector2i]:
	_update_grid_from_tilemap()
	start_cell = game_map.local_to_map(start.position)
	end_cell = game_map.local_to_map(get_local_mouse_position())
	
	var last_cell_tile_type
	if get_last_tile().has_custom_data('tile_type'):
		last_cell_tile_type = get_last_tile().get_custom_data('tile_type')
	
	if last_cell_tile_type == "tree":
		astar_grid.set_point_solid(end_cell, false)
		tree_tile = true
		targeted_tree = tree_dic[end_cell]
	else:
		targeted_tree = null
		
	# if start_cell == end_cell or !astar_grid.is_in_boundsv(start_cell) or !astar_grid.is_in_boundsv(end_cell):
	#	print("issue", astar_grid.is_in_boundsv(start_cell), astar_grid.is_in_boundsv(end_cell))
	#	print(game_map.local_to_map(get_local_mouse_position()))
	
	var id_path = astar_grid.get_id_path(start_cell, end_cell)
	return id_path
	
func get_last_tile() -> TileData:
	var tile = game_map.local_to_map(get_local_mouse_position())
	return game_map.get_cell_tile_data(tile)
	
	
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		find_path()
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		print(tree_tile)
		emit_signal("playerMove", get_aPath(), targeted_tree)
		player_moving = true
					
		
func _on_player_move_done() -> void:
	player_moving = false


func create_tree(location: Vector2i, treeType: GDScript) -> TreeTile:
	var newTree : TreeTile = treeType.new(location)
	print("creating tree at", location)
	newTree.setup(game_map, start)
	add_child(newTree)
	

	return newTree

	
func tree_check() -> bool:
	var target_tile = game_map.local_to_map(get_local_mouse_position())
	for id in tree_dic:
		if id == target_tile:
			return true
	return false
			
