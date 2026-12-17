extends Node2D
@export var bomb_Prefabe: Array[PackedScene]
@export var parallax_2d: Parallax2D
@export var spawnPointXRang: Vector2
@export var spawmPointY: float
@export var spawnIncerment: float

var rng = RandomNumberGenerator.new()
var incerment: float 
var senceAmount

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	parallax_2d.autoscroll.y = GameManger.gameMoveSpeed
	senceAmount = bomb_Prefabe.size()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	incerment += delta
	if incerment > spawnIncerment:
		incerment = 0
		var randomScene = rng.randi_range(0, senceAmount-1)
		var boom = bomb_Prefabe[randomScene].instantiate()
		add_child(boom)
		var spawnPointX = rng.randi_range(spawnPointXRang.x,spawnPointXRang.y)
		boom.position = Vector2(spawnPointX, spawmPointY)
		
