extends Node
@export var parallax_2d: Parallax2D
@export var trationsParallax: Parallax2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var yScrollSpeed = Vector2(0 ,GameManger.gameMoveSpeed)
	parallax_2d.autoscroll = yScrollSpeed
	trationsParallax.autoscroll = yScrollSpeed
