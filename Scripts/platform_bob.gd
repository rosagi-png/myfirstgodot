extends Area3D
@export var fall_resist: float = 3.0
@onready var platform: Node3D = $Platform # Assuming your platform mesh is a child of Area3D
@onready var character_body_3d = null




func _on_body_exited(body):
	if body is CharacterBody3D:
		character_body_3d = null
		print("Character exited platform")
		
func _on_body_entered(body: Node) -> void:
#	if not body.is_in_group("Player"):
#		return
	print ("contact")
#	
	body.global_position.y = 0
	pass # Replace with function body.


func _physics_process(delta):
	if character_body_3d:
		character_body_3d.global_position.y = global_position.y + 0.5
