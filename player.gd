extends CharacterBody2D

@export var accelaration := 10.0
@export var max_speed := 350.0
@export var rotation_speed := 100.0

func _physics_process(delta: float) -> void:
	var input_vector := Vector2(0, Input.get_axis("", ""))
	
	velocity += input_vector * accelaration
	velocity = velocity.limit_length(max_speed)
