extends CharacterBody2D
var BOOST_CHARGE = false
var DIRECTION = ("right")
@onready var sprite_2d: AnimatedSprite2D = $Sprite2D


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Boost"):
		boost_charge()
#Handles the physics for the character's movement
	if Input.is_action_pressed("ui_up") and BOOST_CHARGE == false:
		if velocity.y > -300:
			velocity.y -= 200 * delta
			DIRECTION = ("up")
	if Input.is_action_pressed("ui_down") and BOOST_CHARGE == false:
		if velocity.y < 300:
			velocity.y += 200 * delta
			DIRECTION = ("down")
	if Input.is_action_pressed("ui_left") and BOOST_CHARGE == false:
		if velocity.x > -300:
			velocity.x -= 200 * delta
			DIRECTION = ("left")
	if Input.is_action_pressed("ui_right") and BOOST_CHARGE == false:
		if velocity.x < 300:
			velocity.x += 200 * delta
			DIRECTION = ("right")
	move_and_slide()
	if BOOST_CHARGE == false:
		$Sprite2D.play("Red jet")
func boost_charge(): 
	BOOST_CHARGE = true
	velocity.x = 0
	velocity.y = 0
	$Timer.oneshot()
	if DIRECTION == ("right"):
		velocity.x = 550
		print(DIRECTION)
		$Sprite2D.play("drill")
	if DIRECTION == ("left"):
		velocity.x = -400
		print(DIRECTION)
	if DIRECTION == ("down"):
		velocity.y = 400
		print(DIRECTION)
		$Sprite2D.play("flip(down)")
	if DIRECTION == ("up"):
		velocity.y = -400
		print(DIRECTION)
		$Sprite2D.play("flip(up)") 
func Ship_explode():
	$Sprite2D.play("explode")


func _on_timer_timeout() -> void:
		velocity.x = 0
		velocity.y = 0
		BOOST_CHARGE = false
		$Timer.stop()
