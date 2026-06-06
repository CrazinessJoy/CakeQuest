extends CanvasLayer

signal play_again

func _on_button_pressed() -> void:
	play_again.emit()
