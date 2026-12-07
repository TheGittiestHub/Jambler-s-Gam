extends CharacterBody2D

const VELOCITY = 0
var BOOST_CHARGE = 3
var DIRECTION = ("right")


func _process(delta: float) -> void:
	if Input.is_action_pressed("Boost"):
		BOOST_CHARGE -1
		boost_charge()
#Handles the physics for the character's movement
	if Input.is_action_just_pressed("ui_accept"): 
		velocity.y = VELOCITY
		velocity.x = VELOCITY
	if Input.is_action_pressed("ui_up"):
		if velocity.y > -300:
			velocity.y -= 5
			DIRECTION = ("up")
	if Input.is_action_pressed("ui_down"):
		if velocity.y < 300:
			velocity.y += 5
			DIRECTION = ("down")
	if Input.is_action_pressed("ui_left"):
		if velocity.x > -300:
			velocity.x -= 5
			DIRECTION = ("left")
	if Input.is_action_pressed("ui_right"):
		if velocity.x < 300:
			velocity.x += 5
			DIRECTION = ("right")
	move_and_slide()
func boost_charge():
	velocity.x = 0
	velocity.y = 0
	if DIRECTION == ("right"):
		position.x += 10
		print(DIRECTION)
	if DIRECTION == ("left"):
		position.x -= 10
		print(DIRECTION)
	if DIRECTION == ("down"):
		position.y += 10
		print(DIRECTION)
	if DIRECTION == ("up"):
		position.y -= 10
		print(DIRECTION)
