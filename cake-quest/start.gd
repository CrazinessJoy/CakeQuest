extends Node

var score

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func new_game():
	score = 0
	$Player.start($StartPosition.position)
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")

func game_over():
	$HUD.show_game_over()

func _on_score_timer_timeout():
	score += 1

func _on_start_timer_timeout():
	$MobTimer.start()
	$ScoreTimer.start()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	game_over()
