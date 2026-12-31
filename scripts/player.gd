extends CharacterBody2D


const tile_size: Vector2 = Vector2(16, 16)
var sprite_node_pos_tween: Tween

signal moved
signal player_move_done
signal tree_clicked(location: Vector2i)

func _physics_process(delta: float) -> void:
	if !sprite_node_pos_tween or !sprite_node_pos_tween.is_running():
		if Input.is_action_just_pressed("ui_up") and !$Up.is_colliding():
			_move(Vector2(0, -1))
		elif Input.is_action_just_pressed("ui_down") and !$Down.is_colliding():
			_move(Vector2(0, 1))
		elif Input.is_action_just_pressed("ui_left") and !$Left.is_colliding():
			_move(Vector2(-1, 0))
		elif Input.is_action_just_pressed("ui_right") and !$Right.is_colliding():
			_move(Vector2(1, 0))

func _move(dir: Vector2):
	global_position += dir * tile_size
	$AnimatedSprite2D.global_position -= dir * tile_size
	
	emit_signal("moved")
	
	if sprite_node_pos_tween:
		sprite_node_pos_tween.kill()
	sprite_node_pos_tween = create_tween()
	sprite_node_pos_tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	sprite_node_pos_tween.tween_property($AnimatedSprite2D, "global_position", global_position, 0.185).set_trans(Tween.TRANS_SINE)

func _ready() -> void:
	print(global_position)
	
func _on_player_move(path: Array[Vector2i], last_tile_is_tree: TreeTile) -> void:
	var tree_location : Vector2i
	# convert vectors to moves
	if last_tile_is_tree:
		print("target tree is ", last_tile_is_tree.location)
		print("moved")
		tree_location = path.pop_back()
	var prevMove = null
	for i: Vector2i in path:
		if prevMove != null:
			var dir = i - prevMove
			prevMove = i
			_move(dir)
			await get_tree().create_timer(.2).timeout
		else:
			prevMove = i
	emit_signal("player_move_done")
	if last_tile_is_tree:
		emit_signal("tree_clicked", tree_location)
		
