extends Node
@export var animated_sprite_2d: AnimatedSprite2D
@export var bom_place_holder: Sprite2D
@export var boom_Animations = "Boom"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.position.y +=  GameManger.gameMoveSpeed * delta


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("drill") :
		bom_place_holder.visible = false
		animated_sprite_2d.visible = true
		animated_sprite_2d.play(boom_Animations)
