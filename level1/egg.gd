extends Area2D
# Originally I tried to use Area2D but it creates gravity, it isn't affected by gravity
signal egg_collect

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		egg_collect.emit()
		queue_free()
