class_name ExperienceOrb
extends Area2D

const PICKUP_SPEED := 520.0
const LIFETIME := 20.0
var value := 1
var target: NeonPlayer
var age := 0.0
var collected := false

func setup(player: NeonPlayer, exp_value: int) -> void:
	target = player
	value = exp_value

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	queue_redraw()

func _physics_process(delta: float) -> void:
	age += delta
	if age >= LIFETIME:
		queue_free()
		return
	if is_instance_valid(target) and target.alive and global_position.distance_to(target.global_position) < 100.0:
		global_position = global_position.move_toward(target.global_position, PICKUP_SPEED * delta)
	queue_redraw()

func _on_body_entered(body: Node2D) -> void:
	if collected or not (body is NeonPlayer):
		return
	collected = true
	body.add_experience(value)
	queue_free()

func _draw() -> void:
	draw_circle(Vector2.ZERO, 9.0, Color(0.38, 0.2, 1.0, 0.2))
	draw_circle(Vector2.ZERO, 5.5, Color("9b7bff"))
	draw_circle(Vector2(-2, -2), 1.8, Color("eeeaff"))
