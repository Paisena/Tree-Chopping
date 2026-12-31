class_name tree1
extends TreeTile

func _init(loc: Vector2i) -> void:
	location = loc
	print("node created")
	
	
func setup(game_map: TileMapLayer, player: CharacterBody2D):
	var sprite = Sprite2D.new()
	sprite.texture = load(sprite_path)
	print("thing",game_map)
	
	sprite.position = game_map.map_to_local(location)
	sprite.scale = Vector2(0.5, 0.5)
	self.add_child(sprite)
	
	player.tree_clicked.connect(on_tree_clicked)
	
func on_tree_clicked(tree_location: Vector2i):
	print("tree at", tree_location, self.name)
	
