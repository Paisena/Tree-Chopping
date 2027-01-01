class_name tree1
extends TreeTile

var game_tiles: TileMapLayer

func _init(loc: Vector2i) -> void:
	location = loc
	print("node created")
	
	
func setup(game_map: TileMapLayer, player: CharacterBody2D):
	var sprite = Sprite2D.new()
	#sprite.texture = load(sprite_path)
	print("thing",game_map)
	game_tiles = game_map
	
	sprite.position = game_map.map_to_local(location)
	sprite.scale = Vector2(0.5, 0.5)
	self.add_child(sprite)
	
	player.tree_clicked.connect(on_tree_clicked)
	
func on_tree_clicked(tree_location: Vector2i):
	if location != tree_location:
		return
	print("tree at", tree_location, self.name)
	var newProgressBar = create_progress_bar()
	newProgressBar.bar_over.connect(on_bar_over)
	
func on_bar_over():
	print("done chopping")
	delete()

func create_progress_bar() -> Node:
	var newProgressBar = progress_bar.instantiate()
	self.add_child(newProgressBar)
	return newProgressBar

func delete():
	#await get_tree().create_timer(1).timeout
	game_tiles.set_cell(location, 0, Vector2i(0, 1))
	queue_free()
	
