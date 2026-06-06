extends Node2D

signal level_end

#@export var egg_scene: PackedScene
#@export var sugar_scene: PackedScene
#@export var milk_scene: PackedScene

var ingredients: Array[int] = [0, 0, 0]  # egg, sugar, milk
var interact_label

func start():
#	spawn_ingredients()
	print("Connections:", get_signal_connection_list("level_end"))

	$EndScreen.hide()
	$Bunny.start($StartPosition.position)
	$LevelHUD.update_ingred(ingredients)
	interact_label = $Bunny.get_child(-1).get_child(-2)

func _process(_delta):
	check_ingredients()
	
func end():
	$LevelHUD.get_child(1).hide()
	$Bunny.get_child(1).disabled = true
	# $EndScreen.show()
	# $LevelHUD.show_message('You collected all the ingredients!')
	
	level_end.emit()

#func spawn_ingredients():
	#var egg = egg_scene.instantiate()
	#egg.position = Vector2(880, 570)
	#add_child(egg)
	#egg.connect('egg_collect', Callable(self, '_on_egg_collect'))
	## In a custom signal, it only stays connected to the original scene. 
	## It doesn't connect automatically to instanced scenes.
	## The connect function is needed to connect the signal to every instanced egg

func _on_egg_collect() -> void:
	ingredients[0] += 1
	$LevelHUD.update_ingred(ingredients)

func _on_sugar_collect():
	# Have Bunny say she's been meaning to get that shelf fixed
	ingredients[1] += 1
	$LevelHUD.update_ingred(ingredients)
	
func _on_milk_collect():
	ingredients[2] += 1
	$LevelHUD.update_ingred(ingredients)
	
func check_ingredients():
	if(ingredients == [3, 1, 2]):
		if $Bunny.velocity != Vector2.ZERO:
			return
		else:
			end()
	
func apple_interact():
	interact_label.text = 'They should call it "Red Un-Delicious"'

func fishcan_interact() -> void:
	interact_label.text = "So that's where the smell is coming from..."

func orange_interact() -> void:
	interact_label.text = 'An orange and a banana. It reminds me of this knock-knock joke I used to annoy Ray-Ray with hehe'

func carrot_interact() -> void:
	interact_label.text = "Carrot cake doesn't taste like carrots"
