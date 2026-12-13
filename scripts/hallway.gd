extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_arrow_to_bedroom_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/bedroom.tscn")


func _on_arrow_to_spell_making_room_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/spell_making_room.tscn")


func _on_arrow_to_creature_room_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/creature's_room.tscn")
