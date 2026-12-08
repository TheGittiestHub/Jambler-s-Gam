extends Node2D
const SPEED = -300


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += SPEED * delta


func _on_respawn_timer_timeout() -> void:
	position.x = 1075
	position.y = 64
