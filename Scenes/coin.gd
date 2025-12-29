extends Area3D

func _on_body_entered(body: Node3D) -> void:
	if not body.is_in_group("Player"):
		return
		
	#increase score
	body.increase_score(1)
	queue_free()

@export var rotate_speed : float = 180

@export var bob_height : float = 0.2
@export var bob_speed : float = 5.0
@onready var start_y_pos : float = global_position.y

func _process(delta):
	#rotate the coin
	rotation.y += deg_to_rad(rotate_speed) * delta
	#bob y 
	var time = Time.get_unix_time_from_system()
	var y_pos = ( 1 + sin(time * bob_speed)) / 2 * bob_height 
	global_position.y = start_y_pos + y_pos
	
#1+ pos offset(time - interval *set speed) /2 (amplitude)

#basic sin implementation: pos offset + sin(interval) * amplitude

#on body entered(physicsbody, other)
#if body is not in group ("Player")
#pass
#else (physicsbody,other).increase_score(by1)
#destroy item



	
