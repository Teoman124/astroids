# player.gd
extends CharacterBody2D

@export_group("Movement")
@export var thrust_force := 500.0
@export var rotation_speed := 4.0
@export var max_speed := 400.0
@export var friction := 0.6

func _physics_process(delta: float) -> void:
	# Rotatie
	var rot_input := Input.get_axis("ui_left", "ui_right")
	rotation += rot_input * rotation_speed * delta

	# Stuwen
	if Input.is_action_pressed("ui_up"):
		var thrust_dir := Vector2.RIGHT.rotated(rotation)
		velocity += thrust_dir * thrust_force * delta

	# Wrijving
	velocity = velocity.lerp(Vector2.ZERO, friction * delta)

	# Snelheidslimiet
	velocity = velocity.limit_length(max_speed)

	# Bewegen
	move_and_slide()
