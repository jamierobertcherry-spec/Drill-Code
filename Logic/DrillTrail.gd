extends Line2D
@export var digSpeed = -1.0 # downward forces apllyed to the points
@export var pointRendered = 50 # max amount of point to not chose lag
@export var trailIncerment = 750.0 # min distances between the points spawing
@export var offset : Node2D # where the drill meats the body
@export var endOffset : Node2D # the end of the drill body
@export var drillMove: CharacterBody2D

#adding both starting points on start
func _ready() -> void:
		add_point(Vector2(endOffset.global_position.x, endOffset.global_position.y)) 
		add_point(Vector2(offset.global_position.x, offset.global_position.y)) 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for point in range(points.size()): #get all points
		var pointPostions = get_point_position(point) # get points postions
		set_point_position(point, Vector2(pointPostions.x, pointPostions.y - (digSpeed * GameManger.gameMoveSpeed * delta)))
		# adding the downward forces to the points
		
	if get_point_position(points.size()-1).y < trailIncerment: # making new point where possible
		add_point(Vector2(endOffset.global_position.x, endOffset.global_position.y)) 
		add_point(Vector2(offset.global_position.x, offset.global_position.y)) 
	
	if points.size() > pointRendered: # remvoing the points of screen
		remove_point(0)
