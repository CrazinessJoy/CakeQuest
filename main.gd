extends Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Game_Over.hide()
	$mainHUD.get_child(-1).position.x += 25
	$Game_Over.get_child(-1).position.x += 25
	var target = $Level1.get_child(-2)

	for i in [0, 1]:
		target.get_child(i).position.x += 25
	$mainHUD._ready()
	$mainHUD.show_message("Party Preparations")
	$mainHUD.show()
	
func new_game():
	$Level1.start()

func level1_end():
	print('level1end')
	get_tree().paused = true

	$Game_Over.show()
