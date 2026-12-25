# player.gd
extends CharacterBody2D

@export_group("Movement")
@export var thrust_force := 500.0
@export var rotation_speed := 4.0
@export var max_speed := 400.0
@export var friction := 0.6

@export_group("Shooting")
@export var bullet_scene: PackedScene
@export var fire_rate := 0.25
@export var muzzle_offset := Vector2(0, -20)  # fallback als Muzzle ontbreekt

var _fire_cooldown := 0.0

func _physics_process(delta: float) -> void:
	# Rotatie
	var rot_input := Input.get_axis("ui_left", "ui_right")
	rotation += rot_input * rotation_speed * delta

	# Stuwen
	if Input.is_action_pressed("ui_up"):
		var thrust_dir := Vector2.UP.rotated(rotation)
		velocity += thrust_dir * thrust_force * delta

	# Wrijving
	velocity = velocity.lerp(Vector2.ZERO, friction * delta)

	# Snelheidslimiet
	velocity = velocity.limit_length(max_speed)

	move_and_slide()

func _process(delta: float) -> void:
	_fire_cooldown -= delta
	if Input.is_action_pressed("shoot") and _fire_cooldown <= 0.0:
		_shoot()
		_fire_cooldown = fire_rate

func _shoot() -> void:
	if bullet_scene == null:
		return
	
	var bullet := bullet_scene.instantiate()
	
	var spawn_pos: Vector2
	if has_node("Muzzle"):
		spawn_pos = $Muzzle.global_position
		print("Muzzle exists at: ", spawn_pos, " | Player at: ", global_position)
	else:
		spawn_pos = global_position + muzzle_offset.rotated(rotation)
		print("Fallback spawn at: ", spawn_pos, " | Player at: ", global_position)
	
	bullet.global_position = spawn_pos
	bullet.rotation = rotation
	bullet.direction = Vector2.UP.rotated(rotation)
	
	get_tree().current_scene.add_child(bullet)
