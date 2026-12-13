extends Node2D

var colour_mixing_game = preload("res://scenes/colour_mixing_minigame.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_arrow_to_make_spell_pressed() -> void:
	var new_game = colour_mixing_game.instantiate()
	add_child(new_game)


func _on_arrow_to_hallway_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/hallway.tscn")
