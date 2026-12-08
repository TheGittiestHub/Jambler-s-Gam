extends CharacterBody2D

const VELOCITY = 200
var BOOST_CHARGE = false
var DIRECTION = ("right")
@onready var sprite_2d: AnimatedSprite2D = $Sprite2D


func _process(delta: float) -> void:
	if Input.is_action_just_released("Boost"):
		BOOST_CHARGE = false
	if Input.is_action_pressed("Boost"):
		boost_charge()
#Handles the physics for the character's movement
	if Input.is_action_just_pressed("ui_accept"): 
		velocity.y = VELOCITY
		velocity.x = VELOCITY
	if Input.is_action_pressed("ui_up"):
		if velocity.y > -300:
			velocity.y -= VELOCITY * delta
			DIRECTION = ("up")
	if Input.is_action_pressed("ui_down"):
		if velocity.y < 300:
			velocity.y += VELOCITY * delta
			DIRECTION = ("down")
	if Input.is_action_pressed("ui_left"):
		if velocity.x > -300:
			velocity.x -= VELOCITY * delta
			DIRECTION = ("left")
	if Input.is_action_pressed("ui_right"):
		if velocity.x < 300:
			velocity.x += VELOCITY * delta
			DIRECTION = ("right")
	move_and_slide()
	if BOOST_CHARGE == false:
		$Sprite2D.play("Red jet")
func boost_charge():
	BOOST_CHARGE = true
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
		$Sprite2D.play("flip(down)")
	if DIRECTION == ("up"):
		position.y -= 10
		print(DIRECTION)
		$Sprite2D.play("flip(up)") 
func Ship_explode():
	$Sprite2D.play("explode")
