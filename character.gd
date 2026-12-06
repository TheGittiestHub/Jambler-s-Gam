extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0




func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"): 
		velocity.y = JUMP_VELOCITY
	if Input.is_action_pressed("ui_up"):
		velocity.y -= 5
	if Input.is_action_pressed("ui_down"):
		velocity.y += 5
	move_and_slide()
