extends CanvasLayer

@onready var health_container = $HealthContainer
var hearts : Array = []

@onready var score_text : Label = $ScoreText


func _ready ():
	hearts = health_container.get_children()
	var player = get_parent()
#access parent object (to be referred to as 'player')

	player.OnTakeDamage.connect(_update_hearts)
	player.OnUpdateScore.connect(_update_score_text)
	
	_update_hearts(player.health)

	 #print(hearts.size())
	print(player.health)

func _update_hearts (health : int):
	for i in len(hearts):
		hearts[i].visible = i < health
		

	#print(hearts.size())
	
func _update_score_text (score : int):
	score_text.text = "Score: " + str(score)
	
	
