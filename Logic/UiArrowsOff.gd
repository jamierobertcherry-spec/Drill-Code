extends Node2D
var time = 0
var done = false
@export var arrows :Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	arrows.visible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time += delta
	if time >= 2 and done == false:
		done = true
		arrows.visible = false
