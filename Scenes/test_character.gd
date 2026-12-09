extends CharacterBody2D


var SPEED = 300
var Key2 = false
var Key4 = false
var RotationMultiplier = 0
func _process(delta: float) -> void:
	position += transform.x * SPEED * delta
	SPEED += RotationMultiplier / 3
	if rotation_degrees < 0:
		rotation_degrees += 360
	if rotation_degrees > 360:
		rotation_degrees -= 360
	
	
	
	if Key2 == true:
		rotation_degrees += -4
		if rotation_degrees <= 90 and rotation_degrees >= 0:
			RotationMultiplier -= 2
		elif rotation_degrees >= 270 and rotation_degrees <= 360:
			RotationMultiplier -= 2
		elif rotation_degrees >= 180 and rotation_degrees < 270:
			RotationMultiplier += 2
		elif rotation_degrees < 180 and rotation_degrees > 90:
			RotationMultiplier += 2
			
	elif Key4 == true:
		rotation_degrees += 4
		if rotation_degrees < 270 and rotation_degrees > 90:
			RotationMultiplier -= 2
		else:
			RotationMultiplier += 2

	move_and_slide()
