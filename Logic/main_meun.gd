extends Control
@export var test_drill: PackedScene



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void: # play
	get_tree().change_scene_to_packed(test_drill)


func _on_button_2_pressed() -> void: # options
	pass # Replace with function body.


func _on_button_3_pressed() -> void: # exit
	pass # Replace with function body.
