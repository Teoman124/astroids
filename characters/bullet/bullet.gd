# bullet.gd
extends Area2D

@export var speed := 600.0
@export var lifetime := 1.5

var direction := Vector2.UP

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _physics_process(delta: float) -> void:
	global_position += direction * speed * delta
	lifetime -= delta
	if lifetime <= 0.0:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	# Later: check of het een asteroïde is en die laten splitsen
	if body.has_method("take_hit"):
		body.take_hit()
	queue_free()
