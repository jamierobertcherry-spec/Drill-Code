extends Node
@export var defulatGameMoveSpeed = 500.0
@export var gameMoveSpeed = 200.0
@export var transitonsSpeed = 10.0
@export var transitonsOutSpeed = 400.0
@export var transitonsInTime = 0.1
@export var transitonsOutTime = 0.05
@export var transitonsLenght = 3

@export var isActionable = true
@export var isDead = false

@export var score = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
