extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Create Astar grid
	var astar_grid = AStarGrid2D.new()
	astar_grid.region = Rect2i(0, 0, 32, 32)
	astar_grid.cell_size = Vector2i(16, 16)	
	astar_grid.update()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_player_moved() -> void:
	pass # Replace with function body.
