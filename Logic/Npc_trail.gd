extends Node2D
@export var anchorFollow : Node2D # the drill or where you want point 0 to start
@onready var npcs: Line2D = $Npcs # the line2d that will store the points
@export var distances :float = 50 # how far apart the points are
@export var maxAngle :float = 1.5 # how far each point can rotate
# every one after this is only to get are trail working how we want and wouldn't be need for this normal
@export var bendIncerment :float = 3 # a way to increas the amount the points can bend as they go down
@export var angleCap :float = 40 # a limit on the over all bending of the trail
@export var capOffset :float = 4 # how much each point has to bend back when going to far in one dircestions
@export var digSpeed :float = -1 # downwards and could be removed snf  

# use full values to be able to understand the current state
var canBend = 1 
var directions = 0

func  _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var points = npcs.points # a nice short hand
	var lastForwards = rad_to_deg(angle_difference(deg_to_rad(-90), (anchorFollow.global_rotation)))
	# gettin get the current roations of the drill so that i can use it in circle math
	# refer to Trigonometry link on my blog and scroll down till you find the interactive cricle
	# we want to get the angle for 0 or 360 deger on the cricle which would be the right most point of that circle
	# the drill when not rotate would rotate to 90 degers or at point (0,1)

	# this is to see if the drill is greater than 130 degers or less than 50 degers
	# this is done beacues the trail start looking bad when rotate futher than this
	if lastForwards <= 90 - angleCap or lastForwards >= 90 + angleCap: 
		canBend = 0
	else:
		canBend = 1
	
	# this tell us which way the drill is leaning towards so we can apply the correct values when issues happen
	if lastForwards > 90:
		directions = -1
	elif lastForwards < 90:
		directions = 1
	else:
		directions = 0
	
	points[0] = anchorFollow.global_position # set point 0 postions to the anchor
	
	for point in range(1, npcs.points.size()): # gose for ever other point apart form the first one
		if canBend == 1: # if the trail isn't being forced into a set poitions this added down forces and will correct there postions over time
			points[point] = Vector2(points[point].x, points[point].y - (digSpeed * GameManger.gameMoveSpeed * delta))
		var outPut = Constraintes(points[point], points[point-1], distances, lastForwards, point) # this applys the consraintes and retruns the values needed
		points[point] = Vector2(outPut.x, outPut.y) # this is updating are short hand with the point new constrained postions
		lastForwards = outPut.z # this a value that is very usefull and need to be passed for mutipled time so this allows acsees to it in the next loop
		npcs.points = points # this is resyncing the short hand with the point real postions
	
	#queue_redraw()
	
	
func Constraintes(point : Vector2, anchor: Vector2, distance: float, lastForwards , index :int) -> Vector3:
	# point is the point we are updating
	# anchor is the prevuis point
	# distance is simply how far part the point can be
	# last forwards is the angle the pervious point was facing
	# index is the point index and is useed to apply scaling effects#
	
	# this in a way draw a circle around the anchor and then finds where are point lies on that and returns it's corinates in a form of x,y
	# where x and y is in the ranges of 1 and -1
	var potionsN = (point - anchor).normalized()
	# this then uses those cordanits to find the angle 
	var angle = acos(potionsN.x)
	angle = rad_to_deg(angle)

	# this then compares this point angle to that of the last point and if it out of a set ranges it will limited to it
	if angle > lastForwards + (maxAngle + (bendIncerment * index)):
		angle = lastForwards + (maxAngle + (bendIncerment * index))
	if angle < lastForwards - (maxAngle + (bendIncerment * index)):
		angle = lastForwards - (maxAngle + (bendIncerment * index))
	
	# this will set the points angle to a pre set value if the trail start breaking  form the dirll rotating to much
	if canBend == 0 && ((angle > lastForwards - capOffset && directions == -1) or (angle < lastForwards + capOffset && directions == 1)):
		angle = lastForwards + (capOffset * directions)
	
	# this uses the angle then finds out the corwardint of that and then uses that to find the real disnats
	# we had ingored this to now as by normalzing it we had removed it and having the real coradint only make it harder to caculat
	# this work like and of set as it find the dircestion of the point away form the anchor and then added it back on to have it be it's real disanctes
	var newX = (distance * cos(deg_to_rad(angle))) + anchor.x
	var newY = (distance * sin(deg_to_rad(angle))) + anchor.y
	
	return Vector3(newX, newY, angle) # this then retruns the vaules the easites way i could think of at the time and then does what it need with them
	
#func _draw() -> void:
	#var points = npcs.points
	#for point in range(0, npcs.points.size()):
		#if (point == 0):
		#	draw_circle(points[point], 10, "white")
		#else :
		#	draw_circle(points[point], 10, "green")
