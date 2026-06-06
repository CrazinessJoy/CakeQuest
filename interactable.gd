extends Area2D

@export var interact_name: String = ""
@export var is_interactable: bool = true

func interact():
	await get_parent().interact()   # call the parent’s unique interaction
