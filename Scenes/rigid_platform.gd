extends RigidBody3D
@export var fall_resist: float = 3.0

func _on_body_entered(body: Node) -> void:
	if not body.is_in_group("Player"):
		return
	print ("contact")
	pass # Replace with function body.
