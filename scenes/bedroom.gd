extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_texture_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/hallway.tscn")


func _on_bed_pressed() -> void:
	if Global.day < 5:
		Global.day += 1
	HudOverlay.get_node("DayNumberLabel").text = "Day " + str(Global.day) + "/5"
