extends RigidBody2D

# move params
@export var speed := 1200.0
@export var acceleration := 4800.0

@export var ground_angle_deg := 45:
	set(value):
		ground_angle_deg = value
		_ground_angle_cos = cos(deg_to_rad(value))
@onready var _ground_angle_cos := cos(deg_to_rad(ground_angle_deg))

# state
var move_dir := 0.0
var move_speed := 0.0
var pure_velocity: Vector2:
	get: return Vector2(linear_velocity.x - move_speed, linear_velocity.y)

var is_on_ground := true


func _ready():
	lock_rotation = true
	max_contacts_reported = 8
	contact_monitor = true

func _physics_process(delta: float):
	pass
	

func _integrate_forces(state: PhysicsDirectBodyState2D):
	var delta := state.step
	
	# Handle movement
	var spd := state.linear_velocity.x
	var target_spd := move_dir * speed
	
	if spd * move_dir < 0: move_speed = 0
	elif absf(spd) < absf(move_speed): move_speed = spd
	var spd_delta := target_spd - move_speed
	var mov_acc := minf(acceleration * delta, absf(spd_delta)) * signf(spd_delta)
	
	var old_spd = spd
	spd += mov_acc
	if old_spd * move_dir >= 0: move_speed += mov_acc
	elif old_spd * spd < 0: move_speed = spd
	
	state.linear_velocity = Vector2(spd, state.linear_velocity.y)
	
	# Calculate is_on_floor
	is_on_ground = false
	for i in range(state.get_contact_count()):
		var n = state.get_contact_local_normal(i)
		if n.dot(Vector2.UP) >= _ground_angle_cos:
			is_on_ground = true
	

func jump(v: float):
	if(is_on_ground):
		set_axis_velocity(Vector2.UP * v * mass)
