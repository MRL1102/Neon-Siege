class_name NeonPlayer
extends CharacterBody2D

signal player_died
signal health_changed(current_hp: int, max_hp_value: int)
signal experience_changed(current_exp: int, required_exp: int, current_level: int)
signal level_up(new_level: int)
signal shoot_requested(origin: Vector2, direction: Vector2, damage: int, speed: float)

const MAX_HP := 100
const MOVE_SPEED := 250.0
const FIRE_RATE := 0.30
const BULLET_DAMAGE := 1
const BULLET_SPEED := 700.0
const DAMAGE_COOLDOWN := 0.5
const ARENA_SIZE := Vector2(2400, 1600)

var max_hp := MAX_HP
var hp := MAX_HP
var move_speed := MOVE_SPEED
var fire_rate := FIRE_RATE
var bullet_damage := BULLET_DAMAGE
var bullet_speed := BULLET_SPEED
var current_exp := 0
var exp_required := 5
var level := 1
var aim_direction := Vector2.RIGHT
var fire_timer := 0.0
var invulnerable_timer := 0.0
var muzzle_flash := 0.0
var alive := true

func _ready() -> void:
	queue_redraw()
	health_changed.emit(hp, max_hp)
	experience_changed.emit(current_exp, exp_required, level)

func _physics_process(delta: float) -> void:
	if not alive:
		return
	var input_dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_dir * move_speed
	move_and_slide()
	global_position.x = clamp(global_position.x, 40.0, ARENA_SIZE.x - 40.0)
	global_position.y = clamp(global_position.y, 40.0, ARENA_SIZE.y - 40.0)
	aim_direction = (get_global_mouse_position() - global_position).normalized()
	if aim_direction == Vector2.ZERO:
		aim_direction = Vector2.RIGHT
	fire_timer = maxf(0.0, fire_timer - delta)
	invulnerable_timer = maxf(0.0, invulnerable_timer - delta)
	muzzle_flash = maxf(0.0, muzzle_flash - delta)
	if Input.is_action_pressed("shoot") and fire_timer <= 0.0:
		shoot()
	queue_redraw()

func shoot() -> void:
	fire_timer = fire_rate
	muzzle_flash = 0.06
	shoot_requested.emit(global_position + aim_direction * 27.0, aim_direction, bullet_damage, bullet_speed)

func take_damage(amount: int) -> void:
	if not alive or invulnerable_timer > 0.0:
		return
	hp = max(0, hp - amount)
	invulnerable_timer = DAMAGE_COOLDOWN
	health_changed.emit(hp, max_hp)
	queue_redraw()
	if hp <= 0:
		alive = false
		player_died.emit()

func add_experience(amount: int) -> void:
	if not alive:
		return
	current_exp += amount
	if current_exp >= exp_required:
		current_exp -= exp_required
		level += 1
		exp_required = ceili(float(exp_required) * 1.4)
		experience_changed.emit(current_exp, exp_required, level)
		level_up.emit(level)
	else:
		experience_changed.emit(current_exp, exp_required, level)

func apply_upgrade(id: String) -> void:
	match id:
		"rapid_fire": fire_rate = maxf(0.08, fire_rate * 0.85)
		"swift_step": move_speed *= 1.10
		"power_shot": bullet_damage += 1
		"vitality":
			max_hp += 20
			hp = min(max_hp, hp + 20)
			health_changed.emit(hp, max_hp)
		"bullet_speed": bullet_speed *= 1.15

func _draw() -> void:
	var body_color := Color("8eeeff") if invulnerable_timer <= 0.0 else Color("ffffff")
	draw_circle(Vector2.ZERO, 19.0, body_color)
	draw_arc(Vector2.ZERO, 22.0, 0.0, TAU, 24, Color("236c87"), 2.0)
	var side := aim_direction.orthogonal() * 8.0
	var nose := aim_direction * 31.0
	draw_colored_polygon(PackedVector2Array([aim_direction * 13.0 + side, nose, aim_direction * 13.0 - side]), Color("e4fbff"))
	if muzzle_flash > 0.0:
		draw_circle(aim_direction * 31.0, 11.0, Color(0.4, 0.95, 1.0, muzzle_flash / 0.06))
