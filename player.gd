extends CharacterBody3D

#movement Variables
const SPEED = 5.0
const rotation_speed :float = 10
const JUMP_VELOCITY = 4.5
const gravity:Vector3 = Vector3 (0,-14,0)

#healthVariables
var health : float ;
const healthMax : float = 100;

@onready var front_collider = $ShapeCast3D

func _ready() -> void:
	health = healthMax


func _physics_process(delta: float) -> void:
	
	_handle_movement(delta)
	
	if Input.is_action_just_pressed("attack") : 
		_attack_check()

func _handle_movement(delta) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += gravity * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	var input_dir := Input.get_vector("left", "right", "up", "down")
	var direction := Vector3(input_dir.x, 0, input_dir.y).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		
		var _target_angle = atan2(direction.x,direction.z)
		rotation.y = lerp_angle(rotation.y,_target_angle,rotation_speed * delta)
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()

func _attack_check() -> void:
	front_collider.force_shapecast_update()
	
	if front_collider.is_colliding():
		print("something is colliding")
	pass
