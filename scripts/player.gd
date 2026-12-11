extends CharacterBody2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var side = get_viewport().size.x / 2

const speed: float = 300.0
var click_pos: Vector2 = Vector2()
var last_direction: float = -1.0
var last_pos: Vector2

func _ready() -> void:
	click_pos = Vector2(global_position.x, global_position.y)


func _physics_process(delta) -> void:
	if Input.is_action_pressed("left_click"):
		click_pos = Vector2(get_global_mouse_position().x, global_position.y)
		last_pos = global_position
	
	#if click_pos.x >= side:
		#direction = 1.0
	#else:
		#direction = -1.0
	
	if abs(global_position.x - click_pos.x) <= 5:
		change_animation("STAND")
		velocity = Vector2.ZERO
	else:
		velocity = (click_pos - global_position).normalized() * speed
		change_animation("WALK")
		if (abs(global_position.x - click_pos.x) <= 5):
			velocity = Vector2.ZERO
	move_and_slide()

func change_animation(animation) -> void:
	match animation:
		"WALK":
			$AnimationPlayer.play("walk")
		"STAND":
			$AnimationPlayer.play("stand")


	if last_direction == -1.0:
		if click_pos.x > last_pos.x:
			last_direction == 1.0
			$Sprite2D.flip_h = true
		else:
			$Sprite2D.flip_h = false
