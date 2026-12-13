extends Node2D


@onready var creature = $"Background/Alien"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	creature.update_bowl.connect(_update_bowl)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_arrow_to_hallway_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/hallway.tscn")


func _update_bowl(type: String, intensity: int) -> void:
	if type == "water" && intensity == 2:
		$Background/WaterOverflow2.visible = true
	if type == "food" && intensity == 2:
		$Background/VegetablesOverflow.visible = true
	
