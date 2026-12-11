extends CharacterBody2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var side = get_viewport().size.x / 2

## base player speed
const speed: float = 300.0
## position to go to
var click_pos: Vector2 = Vector2()
## last facing direction since the last time moved
var last_direction: float = -1.0
## previous idle coordinates
var last_pos: Vector2

func _ready() -> void:
	click_pos = Vector2(global_position.x, global_position.y)


func _physics_process(_delta) -> void:
	if Input.is_action_pressed("left_click"):
		click_pos = Vector2(get_global_mouse_position().x, global_position.y)
		last_pos = global_position


	if abs(global_position.x - click_pos.x) <= 5:
		change_animation("STAND")
		velocity = Vector2.ZERO
	else:
		velocity = (click_pos - global_position).normalized() * speed
		change_animation("WALK")
		if (abs(global_position.x - click_pos.x) <= 5):
			velocity = Vector2.ZERO
	move_and_slide()

## updates player's state visually and the direction
func change_animation(animation) -> void:
	match animation:
		"WALK":
			$AnimationPlayer.play("walk")
		"STAND":
			$AnimationPlayer.play("stand")

	if last_direction == -1.0:
		if click_pos.x > last_pos.x:
			@warning_ignore("standalone_expression")
			last_direction == 1.0
			$Sprite2D.flip_h = true
		else:
			$Sprite2D.flip_h = false
