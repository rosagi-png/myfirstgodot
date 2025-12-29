extends Area3D




func _on_area_3d_body_entered(body: Node3D) -> void:
	if not body.is_in_group("Player"):
		return
	print ("player contact")
	pass # Replace with function body.
