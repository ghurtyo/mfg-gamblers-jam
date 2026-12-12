extends Node2D

var random_colour: Color
var selected_colour: Color
var diff: float
var result: int
var category: int


func _ready() -> void:
	colour_mixing_minigame()


func _process(_delta) -> void:
	selected_colour = $ColorRect/ColorPicker.color


func colour_mixing_minigame() -> void:
	random_colour = _generate_random_colour()
	$ColorRect/ColorRect.modulate = random_colour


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
	result = round(calc_colour_difference() * 100000)
	print(result, "%")
	categorise()


func categorise() -> void:
	if result <= 10:
		category = 0
	elif result <= 50:
		category = 1
	else:
		category = 2
	match category:
		0:
			print("excellent")
		1:
			print("Good")
		2:
			print("Terrible")
# make custom signal to tell script to unhide water/food bowl overflow or wtv
