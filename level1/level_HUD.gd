extends CanvasLayer

func update_ingred(array):  
	$Items.text = "Eggs: " + str(array[0]) + "\n" + "Sugar: " + str(array[1]) + "\n" + "Milk: " + str(array[2])

func show_message(text):
	$Message.text = text
	$Message.show()
