class_name NeonBullet
extends Area2D

const MAX_LIFETIME := 1.8
var direction := Vector2.RIGHT
var speed := 700.0
var damage := 1
var lifetime := 0.0

func setup(new_direction: Vector2, new_damage: int, new_speed: float) -> void:
	direction = new_direction.normalized()
	damage = new_damage
	speed = new_speed
	rotation = direction.angle()

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	queue_redraw()

func _physics_process(delta: float) -> void:
	global_position += direction * speed * delta
	lifetime += delta
	if lifetime >= MAX_LIFETIME:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body is NeonEnemy:
		body.take_damage(damage)
		queue_free()

func _draw() -> void:
	draw_circle(Vector2.ZERO, 5.0, Color("f7ff88"))
	draw_circle(Vector2.ZERO, 10.0, Color(0.7, 1.0, 0.4, 0.16))
