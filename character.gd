extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
		
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept"): 
		velocity.y = JUMP_VELOCITY
	if Input.is_action_pressed("ui_up"):
		velocity.y -= 7
	if Input.is_action_pressed("ui_down"):
		velocity.y += 7
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	pass

	move_and_slide()
