# Player2.gd
# Attach this to a CharacterBody2D. Uses your existing InputMap actions: 
#   "walk_left", "walk_right", "walk_up", "walk_down"
# Speed is 50 px/sec by default.

extends CharacterBody2D

@export var speed: int = 50

func _physics_process(delta: float) -> void:
	var dir := Vector2.ZERO

	# 1) Check horizontal first. If Left or Right is held, move only horizontally:
	if Input.is_action_pressed("walk_left"):
		dir.x = -1
	elif Input.is_action_pressed("walk_right"):
		dir.x = 1
	# 2) Only if no horizontal key is pressed, check vertical:
	elif Input.is_action_pressed("walk_up"):
		dir.y = -1
	elif Input.is_action_pressed("walk_down"):
		dir.y = 1

	# 3) Apply speed (no need to normalize—you only ever have (±1, 0) or (0, ±1) or (0, 0))
	velocity = dir * speed

	# 4) Move & slide
	move_and_slide()
