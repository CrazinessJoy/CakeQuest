extends Area2D

signal milk_collect

func _on_body_entered_(body: Node2D) -> void:
	if(body.is_in_group("player")):
		milk_collect.emit()
		queue_free()
