extends CharacterBody3D

#movement Variables
const moveSpeed = 5.0
const rotation_moveSpeed :float = 10
const jumpVelocity = 4.5
const gravity:Vector3 = Vector3 (0,-14,0)

#healthVariables
var health : float ;
const healthMax : float = 100;

@onready var frontCollider = $ShapeCast3D

func _ready() -> void:
	health = healthMax


func _physics_process(delta: float) -> void:
	
	HandleMovement(delta)
	
	if Input.is_action_just_pressed("attack") : 
		AttackCheck()

func HandleMovement(delta) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += gravity * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jumpVelocity

	# Get the input direction and handle the movement/deceleration.
	var input_dir := Input.get_vector("left", "right", "up", "down")
	var direction := Vector3(input_dir.x, 0, input_dir.y).normalized()
	if direction:
		velocity.x = direction.x * moveSpeed
		velocity.z = direction.z * moveSpeed
		
		var _target_angle = atan2(direction.x,direction.z)
		rotation.y = lerp_angle(rotation.y,_target_angle,rotation_moveSpeed * delta)
		
	else:
		velocity.x = move_toward(velocity.x, 0, moveSpeed)
		velocity.z = move_toward(velocity.z, 0, moveSpeed)

	move_and_slide()

func AttackCheck() -> void:
	frontCollider.force_shapecast_update()
	
	if frontCollider.is_colliding():
		print("something is colliding")
		
		for i in range(frontCollider.get_collision_count()) :
			var object = frontCollider.get_collider(i)
			print(object.name,"hit")
