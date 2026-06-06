extends CanvasLayer

# Notifies `Main` node that the button has been pressed
signal start_game

func _ready():
	$Screen.show()
	$StartButton.show()
	$Message.show()

func show_message(text):
	$Message.text = text
	$Message.show()
	$MessageTimer.start()
	
func show_game_over():
	show_message("Game Over")
	# Wait until the MessageTimer has counted down.
	await $MessageTimer.timeout

	$Message.text = "Start!"
	$Message.show()
	# Make a one-shot timer and wait for it to finish.
	await get_tree().create_timer(1.0).timeout
	$StartButton.show()
	
func _on_start_button_pressed():
	$StartButton.hide()
	show_message("Collect the ingredients!")
	await $MessageTimer.timeout
	$Screen.hide()
	start_game.emit()
	

func _on_message_timer_timeout():
	$Message.hide()
