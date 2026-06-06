extends Area2D

signal sugar_collect

func _on_body_entered(body: Node2D) -> void:
	if(body.is_in_group("player")):
		sugar_collect.emit()
		queue_free()
