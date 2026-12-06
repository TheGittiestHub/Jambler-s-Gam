extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0




func _action(Input):
	if Input.is_action_just_pressed("ui_accept"): 
		velocity.y = JUMP_VELOCITY
	if Input.is_action_pressed("ui_up"):
		velocity.y -= 5
	if Input.is_action_pressed("ui_down"):
		velocity.y += 5
	if Input.is_action_released("ui_up"):
		velocity.y = 0
	if Input.is_action_released("ui_down"):
		velocity.y = 0

	move_and_slide()
