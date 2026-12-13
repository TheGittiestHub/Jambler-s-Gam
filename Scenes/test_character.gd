extends CharacterBody2D


var SPEED = 300
var Key2 = false
var Key4 = false
var Key3 = false
var Key1 = false
var Exploding = false
var DrillRolling = false
var TeleportPoint = int(1)
var TeleportLocation := Vector2(0, 0)
var RotationMultiplier = 0
var Spinning = false
var Boost = 0
var Visited = 0
var CanTp = true
var Shooting = false
var GunEmerging = false
var GunRetracting = false
var Exploded = false

#_process starts
func _process(delta: float) -> void:
	print ()
	if Exploding == true:
		$Visuals.play("Explode")
	elif Exploding == false:
		position += transform.x * SPEED * delta
		SPEED += RotationMultiplier / 3 + Boost
		if rotation_degrees < 0:
			rotation_degrees += 360
		if rotation_degrees > 360:
			rotation_degrees -= 360
		if Boost > 0:
			Boost -= 1
		if GunRetracting == true:
			$Visuals.play("Gun Retracting")
		elif Key1 == false and Key3 == false and CanTp == true and GunRetracting == false and DrillRolling == false and Spinning == false:
			if Key2 == false or Key4 == false:
				$Visuals.play("Gliding")
		Shoot()
			
		if Key1 == true and Key2 == true and Key3 == true or Key1 == true and Key2 == true and Key4 == true or Key1 == true and Key3 == true and Key4 == true or Key2 == true and Key3 == true and Key4 == true:
			DrillRoll()
		if Key1 == true and Key2 == true and Key3 == false and Key4 == false or Key3 == true and Key4 == true and Key1 == false and Key2 == false:
			Spin()
		if Key2 == true and Key4 == true and Key3 == false and Key1 == false:
			$Visuals.play("Boosting")
			Boost += 2
		elif Key2 == true and Key4 == false and CanTp == true and Key3 == false and Key1 == false:
			TiltUp()
			
		elif DrillRolling == true:
			$Visuals.play("Drill Roll")
		elif Key4 == true and Key2 == false and CanTp == true and Key3 == false and Key1 == false:
			TiltDown()
		elif Spinning == true:
			$Visuals.play("Saw Spin")
		elif Key3 == true or CanTp == false:
			$Visuals.play("Teleport")
			Teleport()
#_process ends

func Teleport():
	if Key3 == true and Key1 == false and Key2 == false and Key4 == false:
		if CanTp == true and Spinning == false and DrillRolling == false:
			SPEED = 300
			Boost = 0
			CanTp = false
			await get_tree().create_timer(0.5).timeout
			if Spinning == false and DrillRolling == false:
				position = TeleportLocation
				await get_tree().create_timer(0.75).timeout
				CanTp = true
				$Visuals.play("Gliding")
		
		
func DrillRoll():
	if DrillRolling == false:
		CanTp = true
		$Visuals.play("Drill Roll")
		DrillRolling = true
		$"Collector/Collector Shape".set_deferred("disabled", false)
		SPEED += 800
		Boost += 10
		await get_tree().create_timer(0.9).timeout
		CanTp = true
		SPEED -= 800
		DrillRolling = false
		$"Collector/Collector Shape".set_deferred("disabled", true)
		$Visuals.play("Gliding")


	move_and_slide()


func _on_collider_body_entered(body: Node2D) -> void:
	Exploding = true
	$Visuals.play("Explode")
	await get_tree().create_timer(1.125).timeout
	Exploded = true
	$"../..".Died = true
	

	
func Emerging():
	if Key2 == false and Key3 == false and Key4 == false:
		GunEmerging = true
		$"Gun Bullets/Gun Bullets Shape".set_deferred("disabled", false)
		SPEED -= 50
		$Visuals.play("Gun Emerging")
		await get_tree().create_timer(0.25).timeout
		GunEmerging = false
		Shooting = true
	
func Retracting():
	if Shooting == true and CanTp == true and Spinning == false and DrillRolling == false:
		Shooting = false
		GunRetracting = true
		$Visuals.play("Gun Retracting")
		await get_tree().create_timer(0.2).timeout
		GunRetracting = false
		$"Gun Bullets/Gun Bullets Shape".set_deferred("disabled", true)
		Shooting = false
		
func TiltUp():
	$Visuals.play("Gliding")
	rotation_degrees += -4
	if rotation_degrees <= 90 and rotation_degrees >= 0:
		RotationMultiplier -= 2
	elif rotation_degrees >= 270 and rotation_degrees <= 360:
		RotationMultiplier -= 2
	elif rotation_degrees >= 180 and rotation_degrees < 270:
		RotationMultiplier += 2
	elif rotation_degrees < 180 and rotation_degrees > 90:
		RotationMultiplier += 2
		
func TiltDown():
	$Visuals.play("Gliding")
	rotation_degrees += 4
	if rotation_degrees < 270 and rotation_degrees > 90:
		RotationMultiplier -= 2
	else:
		RotationMultiplier += 2
		
func Shoot():
	if Shooting == true and Key1 == true and Key2 == false and Key3 == false and Key4 == false:
		$Visuals.play("Gun Firing")
		SPEED -= 50
		
func Spin():
	if Shooting == false and GunEmerging == false and GunRetracting == false:
		CanTp = true
		if Spinning == false:
			$Visuals.play("Saw Spin")
			$"Collector/Collector Shape".set_deferred("disabled", false)
			Spinning = true
			await get_tree().create_timer(0.9).timeout
			Spinning = false
			CanTp = true
			$Visuals.play("Gliding")
			$"Collector/Collector Shape".set_deferred("disabled", true)
			



func _on_collector_body_entered(body: Node2D) -> void:
	pass
