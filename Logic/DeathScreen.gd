extends Control
@export var panel: Panel
@export var label: Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	panel.visible = false
	GameManger.isDead = false
	GameManger.isActionable = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GameManger.isDead == true && panel.visible == false:
		deathScreen()
	
func deathScreen() -> void:
	label.visible = false
	panel.visible = true


func _on_button_pressed() -> void:
	get_tree().reload_current_scene()
