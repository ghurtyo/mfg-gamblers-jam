extends CharacterBody2D

@export var speed: float = 150

var current_state := creature_states.MOVERIGHT  # self-explanatory
var target_pos: int
var last_direction := 1.0
var state: int # randomized state number
var craving: int # randomized craving number
enum creature_states {MOVERIGHT, MOVELEFT, REST, STAND}
enum cravings {WATER, FOOD, STAR}
var is_craving := false


func _ready() -> void:
	random_generation()
	cravings_random_generation()

 
func _physics_process(_delta) -> void:
	match current_state:
		creature_states.MOVERIGHT:
			move_right()
		creature_states.MOVELEFT:
			move_left()
		creature_states.REST:
			rest()
		creature_states.STAND:
			stand()
	move_and_slide()


func move_right() -> void:
	velocity = Vector2.RIGHT * speed
	$Sprite2D.flip_h = false
	last_direction = 1.0
	change_animation("WALK")


func move_left() -> void:
	velocity = Vector2.LEFT * speed
	$Sprite2D.flip_h = true
	last_direction = -1.0
	change_animation("WALK")


func rest() -> void:
	velocity = Vector2.ZERO
	if last_direction == 1.0:
		$Sprite2D.flip_h = false
	else:
		$Sprite2D.flip_h = true
	change_animation("REST")


func stand() -> void:
	velocity = Vector2.ZERO
	if last_direction == 1.0:
		$Sprite2D.flip_h = false
	else:
		$Sprite2D.flip_h = true
	change_animation("stand")


func random_generation() -> void:
	state = randi() % 4
	random_state()


# idk what to call it, sorry
func random_state() -> void:
	match state:
		0:
			current_state = creature_states.MOVERIGHT
		1:
			current_state = creature_states.MOVELEFT
		2:
			current_state = creature_states.REST
		3:
			current_state = creature_states.STAND


func change_animation(animation) -> void:
	match animation:
		"WALK":
			$AnimationPlayer.play("walk")
		"STAND":
			$AnimationPlayer.play("stand")
		"REST":
			$AnimationPlayer.play("rest")


func _on_timer1_timeout() -> void:
	random_generation()
	$Timer1.start()

# checks if currently craving something rn
# if nothing, spawns in a random number
# matches it to the node
# player clicks on the node (button) and has to play a short game
# cravings disappear

func cravings_random_generation() -> void:
	if !is_craving:
		craving = randi() % 3
		bubble()
		print("random gen :p")


func bubble() -> void:
	match craving:
		0:
			$Control/WaterButton.visible = true
			print("0")
		1:
			$Control/FoodButton.visible = true
			
			print("1")
		2:
			$Control/StarButton.visible = true
			print("2")
	is_craving = true


func _on_water_button_pressed() -> void:
	$Control/WaterButton.visible = false
	is_craving = false
	timer2()


func _on_food_button_pressed() -> void:
	$Control/FoodButton.visible = false
	is_craving = false
	timer2()


func _on_star_button_pressed() -> void:
	$Control/StarButton.visible = false
	is_craving = false
	timer2()


func timer2() -> void:
	$Timer2.start()


func _on_timer_2_timeout() -> void:
	cravings_random_generation()
