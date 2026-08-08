class_name NeonEnemy
extends CharacterBody2D

signal enemy_died(position: Vector2, exp_value: int)

const HP := 2
const MOVE_SPEED := 100.0
const CONTACT_DAMAGE := 10
const CONTACT_DISTANCE := 31.0

var hp := HP
var move_speed := MOVE_SPEED
var target: NeonPlayer
var contact_timer := 0.0
var hit_flash := 0.0
var dying := false

func setup(player: NeonPlayer, speed_multiplier: float) -> void:
	target = player
	move_speed = MOVE_SPEED * speed_multiplier

func _physics_process(delta: float) -> void:
	if dying or not is_instance_valid(target) or not target.alive:
		return
	var offset := target.global_position - global_position
	velocity = offset.normalized() * move_speed
	move_and_slide()
	contact_timer = maxf(0.0, contact_timer - delta)
	if offset.length() <= CONTACT_DISTANCE and contact_timer <= 0.0:
		target.take_damage(CONTACT_DAMAGE)
		contact_timer = 0.45
	hit_flash = maxf(0.0, hit_flash - delta)
	queue_redraw()

func take_damage(damage: int) -> void:
	if dying:
		return
	hp -= damage
	hit_flash = 0.09
	if hp <= 0:
		die()
	queue_redraw()

func die() -> void:
	if dying:
		return
	dying = true
	collision_layer = 0
	enemy_died.emit(global_position, 1)
	var tween := create_tween()
	tween.set_parallel(true)
	tween.tween_property(self, "scale", Vector2.ZERO, 0.18)
	tween.tween_property(self, "modulate:a", 0.0, 0.18)
	tween.tween_callback(queue_free).set_delay(0.19)

func _draw() -> void:
	var color := Color.WHITE if hit_flash > 0.0 else Color("ff4f7b")
	draw_circle(Vector2.ZERO, 16.0, color)
	draw_arc(Vector2.ZERO, 20.0, 0.0, TAU, 16, Color("a71d48"), 2.0)
	draw_circle(Vector2(-5, -3), 2.5, Color("210c1b"))
	draw_circle(Vector2(5, -3), 2.5, Color("210c1b"))
