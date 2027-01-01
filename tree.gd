@abstract
class_name TreeTile
extends Node

var location: Vector2i
var durability: float
var sprite_path: String = "C:/Game Projects/Tree Chopping/assets/brackeys_platformer_assets/sprites/Highlight.png"
var player_scene = preload("res://scenes/Player.tscn")
var progress_bar = preload("res://scenes/progess_bar.tscn")
 
func _init(loc: Vector2i) -> void:
	location = loc

func setup_sprite(gamemap):
	pass
	
func delete():
	pass
	
