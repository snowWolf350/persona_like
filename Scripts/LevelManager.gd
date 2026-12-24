extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



func _on_player_entered(body: Node3D) -> void:
	print(body.name + "Player has entered")
	pass # Replace with function body.
