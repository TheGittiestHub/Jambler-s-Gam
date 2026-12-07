extends CharacterBody2D

const VELOCITY = 0




func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"): 
		velocity.y = VELOCITY
		velocity.x = VELOCITY
	if Input.is_action_pressed("ui_up"):
		if velocity.y > -300:
			velocity.y -= 4
	if Input.is_action_pressed("ui_down"):
		if velocity.y < 300:
			velocity.y += 4
	if Input.is_action_pressed("ui_left"):
		if velocity.x > -300:
			velocity.x -= 4
	if Input.is_action_pressed("ui_right"):
		if velocity.x < 300:
			velocity.x += 4
	move_and_slide()
