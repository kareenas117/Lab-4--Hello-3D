extends CharacterBody3D

var speed = 5.0
var gravity = 9.8

func _physics_process(delta):
	# Gravity
	if not is_on_floor():
		velocity.y -= gravity * delta

	# Arrow key movement
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var move = Vector3(input_dir.x, 0, input_dir.y)

	velocity.x = move.x * speed
	velocity.z = move.z * speed

	move_and_slide()
