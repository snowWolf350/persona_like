extends CharacterBody3D

@export var player : CharacterBody3D
@onready var nav_agent : NavigationAgent3D = $NavigationAgent3D

const speed = 3.5
const jump_velocity = 4.5


func _physics_process(_delta: float) -> void:
	
	nav_agent.target_position = player.global_position
	
	if not nav_agent.is_navigation_finished() :
		var next_position = nav_agent.get_next_path_position()
		
		var direction = global_position.direction_to(next_position).normalized()
		
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = 0
		velocity.z = 0

	move_and_slide()
