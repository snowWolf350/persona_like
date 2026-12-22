extends Camera3D

@export var player : CharacterBody3D
var playerDistance : float
@export var playerZMin : float = 4.5
@export var playerRightMax : float = 2
@export var playerLeftMax : float = -2
@export var playerZMax : float = 8
@export var cameraSpeed : float = 5
var cameraVelocity = Vector3.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	#get player position
	var playerPosition = player.global_position
	
	#calculate distances
	var zDistance = global_position.z - playerPosition.z
	var xDistance = global_position.x - playerPosition.x
	
	#check if player is going out of frame
	var targetVelocity = Vector3.ZERO
	
	if(zDistance < playerZMin) : 
		targetVelocity.z = cameraSpeed
	elif(zDistance > playerZMax) : 
		targetVelocity.z = -cameraSpeed
	
	if(xDistance > playerRightMax) :
		targetVelocity.x = -cameraSpeed
	elif(xDistance < playerLeftMax) :
		targetVelocity.x = cameraSpeed
	# Normalize diagonal movement
	if (targetVelocity.length() > cameraSpeed):
		targetVelocity = targetVelocity.normalized() * cameraSpeed
	
	#camera has to be moved somewhere
	cameraVelocity = cameraVelocity.move_toward(targetVelocity, cameraSpeed * delta)
	global_position += cameraVelocity * delta
	
