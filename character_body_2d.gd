extends CharacterBody2D


const SPEED = 300.0
var is_attacking = false

func _input(event: InputEvent) -> void:
	var attack = event.is_action_pressed("Attack")
	if attack:
		$Polygons/AnimationPlayer.play("Attack")
	else:
		$Polygons/AnimationPlayer.stop()

func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
