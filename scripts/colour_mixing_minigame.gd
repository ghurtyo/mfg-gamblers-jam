extends Node2D

var random_colour: Color
var selected_colour: Color
var diff: float
var result: int
var average: int
var category: int
var count := 0
var current_selection := 0
var allowed := [0]
var items := ["food", "water", "toys"]


func _ready() -> void:
	colour_mixing_minigame()
	$ColorRect/WaterNotAButton.disabled = true
	$ColorRect/StarNotAButton.disabled = true


func _process(_delta) -> void:
	selected_colour = $ColorRect/ColorPicker.color
	selection()


func colour_mixing_minigame() -> void:
	random_colour = _generate_random_colour()
	$ColorRect/RandomColour.modulate = random_colour


func _generate_random_colour() -> Color:
	return Color(
		randf(), # red
		randf(), # green
		randf(), # blue
	)


func calc_colour_difference() -> float:
	diff = abs((random_colour.r - selected_colour.r) + (random_colour.g - selected_colour.g) + (random_colour.b - selected_colour.b))
	var percentage = diff / (255 * 3)
	return percentage


func _on_button_pressed() -> void:
	if count < items.size():
		count += 1
		allowed.append(count)
		if count == 1:
			$ColorRect/WaterNotAButton.disabled = false
		if count == 2:
			$ColorRect/StarNotAButton.disabled = false
	result = round(calc_colour_difference() * 100000)
	@warning_ignore("integer_division")
	average = round(result / count)
	print(result, "%")
	categorise()


func categorise() -> void:
	if average <= 10:
		category = 0
	elif average <= 50:
		category = 1
	else:
		category = 2
	match category:
		0:
			$ColorRect/CurrentStatusLabel.text = "Current Status: Excellent"
		1:
			$ColorRect/CurrentStatusLabel.text = "Current Status: Okay"
		2:
			$ColorRect/CurrentStatusLabel.text = "Current Status: Terrible"
	colour_mixing_minigame()
# click on bubble (cannot if dont have the required thing first)
# tell to go to spell making room
# make custom signal to tell script to unhide water/food bowl overflow or wtv
# player plays 1 game: food, 2: water, 3: toy
# emit diff signals for each
# unhide corresponding assets


func _on_right_arrow_pressed() -> void:
	var to_be_selected := current_selection + 1
	if to_be_selected >= items.size():
		to_be_selected = 0
	if allowed.has(to_be_selected):
		current_selection = to_be_selected


func _on_left_arrow_pressed() -> void:
	var to_be_selected := current_selection - 1
	if to_be_selected < 0:
		to_be_selected = items.size() - 1
	if allowed.has(to_be_selected):
		current_selection = to_be_selected


func selection() -> void:
	match current_selection:
		0:
			$ColorRect/GetItemLabel.text = "Get " + str(items[0])
		1:
			$ColorRect/GetItemLabel.text = "Get " + str(items[1])
		2:
			$ColorRect/GetItemLabel.text = "Get " + str(items[2])


func _on_get_item_button_pressed() -> void:
	Global.inventory.append(current_selection)
	queue_free()
