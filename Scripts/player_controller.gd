extends CharacterBody3D

signal OnTakeDamage(hp: int)
signal OnUpdateScore(score: int)

@export var health : int = 3

@export var move_speed : float = 3.0
@export var jump_force : float = 8.0
@export var gravity : float = 20.0

@export var jump_energy : float = 1.0

@onready var player : CharacterBody3D = $Player
@onready var marker : Marker3D = $Marker3D

@onready var camera : Camera3D = $Camera3D
@onready var audio = $AudioStreamPlayer 

var coin_sfx : AudioStream = preload("res://Audio/coin.wav")
var take_damage_sfx : AudioStream = preload("res://Audio/take_damage.wav")

func _ready(): 
	print ("ready")
	
#	player.position = marker.position
	

func _physics_process(delta):
	# gravity
	
	velocity.y -= gravity * delta	

	# jump energy 
	if is_on_floor():
		jump_energy = 1.0
		#print(jump_energy)
		
	elif jump_energy <= 0.90:
		jump_energy = 0
		#print(jump_energy)
			
	# jump when on ground
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = jump_force*jump_energy
		jump_energy = jump_energy
		#print(jump_energy)
		
	#jump when in air
	elif Input.is_action_pressed("jump") and (velocity.y >= -1 && velocity.y < 0):
		velocity.y = jump_force * (jump_energy - gravity * delta)
		jump_energy = jump_energy*.9
		#print(jump_energy)
		
	# movement
	var move_input : Vector2 = Input.get_vector("move_right", "move_left", "move_back", "move_forward")
	var move_dir : Vector3 = Vector3(move_input.x, 0, move_input.y)
	#print(move_input)
	#print(move_dir)
	
	if is_on_floor():
		velocity.x = move_dir.x * move_speed
		velocity.z = move_dir.z * move_speed
		
	elif not is_on_floor():
		velocity.x = move_dir.x * move_speed/2
		velocity.z = move_dir.z * move_speed/2
	
	move_and_slide()
	
func _process (delta):
	if global_position.y < -5:
		_game_over()
	
#	y axis orientation
func take_damage (amount : int):
	health -= amount
	OnTakeDamage.emit(health)
	_play_sfx(take_damage_sfx)
	
	if health <= 0:
		_game_over()

func _game_over():
	PlayerStats.score = 0 
	get_tree().change_scene_to_file("res://Scenes/menu.tscn")
	
func increase_score(amount : int) :
	PlayerStats.score += amount
	OnUpdateScore.emit(PlayerStats.score)
	print(PlayerStats.score)
	_play_sfx(coin_sfx)
	
func _play_sfx (sound : AudioStream):
	audio.stream = sound
	audio.play()
	
