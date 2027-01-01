extends Node2D

var duration
@onready var progressBar = $ProgressBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	progressBar.value -= 1
	
	if progressBar.value <= 0:
		bar_end()
		
func bar_end():
	print("chopping over")
	queue_free()
