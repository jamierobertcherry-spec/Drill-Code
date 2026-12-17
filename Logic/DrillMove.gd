extends CharacterBody2D
@export var control: Control

@export var speed = 300.0 # how fast it moves left and right
@export var rotateSpeed = 25.0 # how fast it turns left and right

@export var maxRoations = 60 # how far it can turn left and right
@export var realignmentAngle = 5 
@export var realignmentTime = 3

@export var loopdistances = 330

@export var rotateAngle = 0.0 # // keep track of the drills roations

@export var npcsPrefabes: Array[PackedScene]
@export var npcs: Array[Node2D]
@export var maxNpcs: int
@export var NpcHolder: Node2D
@export var npcTrail: Line2D
var npcsAmount = 0

var lastMoveTimer = 1.0
var lastRotateAngle = 0.0

var isTrationsing = false
var lastGameSpeed = 0.0
var transtionsTime = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rotateAngle = 0
	GameManger.gameMoveSpeed = GameManger.defulatGameMoveSpeed
	GameManger.score = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velocity = self.velocity
	
	lastMoveTimer += delta / realignmentTime
	lastMoveTimer = clamp(lastMoveTimer, 0, realignmentTime)
	
	var movement = 0
	if GameManger.isActionable == true:
		movement = Input.get_axis("move_left", "move_right") # Get the input direction
	if movement != 0:
		rotateAngle += rotateSpeed * movement * delta # update current roations with your input to changes it
		lastMoveTimer = 0
		lastRotateAngle = rotateAngle
	
	if abs(rotateAngle) < realignmentAngle && rotateAngle != 0 :
		rotateAngle = lerp(lastRotateAngle ,0.0, lastMoveTimer/1)
	
	rotateAngle = clampf(rotateAngle, -maxRoations, maxRoations) # limits your movement to your max angle
	var drillFowrads = rotateAngle / maxRoations # get a value between 1 and -1 on how close the dirll is to being at it max angle
	
	
	velocity.x = speed * drillFowrads * delta # move the drill left and right by the factor it is turning
	self.velocity = velocity # applies the current horzantal movemnt
	self.rotation_degrees = rotateAngle # applies the current roations of the dirll
	move_and_slide()
	
	if npcsAmount > 0:
		MoveNpc()
	
	if isTrationsing && transtionsTime < GameManger.transitonsLenght  && isTrationsing:
		transtionsTime += delta
		GameManger.gameMoveSpeed = clampf(lerpf(lastGameSpeed, GameManger.transitonsSpeed, transtionsTime / GameManger.transitonsInTime), GameManger.transitonsSpeed, lastGameSpeed)
		
	if transtionsTime > GameManger.transitonsLenght :
		lastGameSpeed = GameManger.gameMoveSpeed
		GameManger.gameMoveSpeed =  lerpf(lastGameSpeed, GameManger.transitonsOutSpeed, (transtionsTime - GameManger.transitonsLenght)/ GameManger.transitonsOutTime)
		if transtionsTime > GameManger.transitonsLenght + GameManger.transitonsOutTime :
			isTrationsing = false


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("bomb") :
		Death(area)
	
	if area.is_in_group("transctions") && !isTrationsing :
		lastGameSpeed = GameManger.gameMoveSpeed
		transtionsTime = 0
		print("enter")
		isTrationsing = true
		
	if area.is_in_group("npc"):
		if npcsAmount < maxNpcs:
			var npc = npcsPrefabes[area.get_parent().npcsNum].instantiate()
			NpcHolder.add_child(npc)
			npcs[npcsAmount] = npc
			npcsAmount += 1
		
func Death(area: Area2D) -> void:
	if area.is_in_group("bomb"):
		GameManger.gameMoveSpeed = 0
		GameManger.isActionable = false
		self.velocity = Vector2(0,0)
		await get_tree().create_timer(1.5).timeout
		Dead()
		
func Dead():
	GameManger.isDead = true
	
func MoveNpc():
	for npc in range(0, npcsAmount):
		npcs[npc].position = npcTrail.points[npc+1]
