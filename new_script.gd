extends Node

var move_input : Vector2 = Input.get_vector("move_right", "move_left", "move_forward", "move_back")

@export var move_Speed : float = 3.0

var move_dir : Vector3 = Vector3(move_input.x, 0, move_input.y)
