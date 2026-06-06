extends Node2D

func _ready():
	start()

func start():
	$Ray.start($StartPosition.position)
	
func end():
	$end_screen.show()
