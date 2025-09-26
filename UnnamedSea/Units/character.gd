extends RigidBody2D

# signals
signal ground_state_changed(is_on_floor: bool)

# move params
@export var speed := 1200.0
@export var acceleration := 6000.0

@export var ground_angle_deg := 45:
	set(value):
		ground_angle_deg = value
		_ground_angle_cos = cos(deg_to_rad(value))
@onready var _ground_angle_cos := cos(deg_to_rad(ground_angle_deg))

# state
var move_dir := 0.0

var is_on_floor := true:
	set(value):
		if is_on_floor == value: return
		is_on_floor = value
		ground_state_changed.emit(value)

var _aligning_enable := true


func _ready():
	lock_rotation = true
	max_contacts_reported = 8
	contact_monitor = true
	
	ground_state_changed.connect(_on_ground_state_changed)
	

func _physics_process(delta: float):
	pass
	

func _integrate_forces(state: PhysicsDirectBodyState2D):
	var delta := state.step
	
	# Calculate is_on_floor
	var on_floor = false
	for i in range(state.get_contact_count()):
		var n = state.get_contact_local_normal(i)
		if n.dot(Vector2.UP) >= _ground_angle_cos:
			on_floor = true
	is_on_floor = on_floor
	
	# Handle movement
	var spd := state.linear_velocity.x
	var target_spd := move_dir * speed
	var spd_delta := target_spd - spd
	
	if not _aligning_enable and spd_delta*target_spd <= 0:
		spd_delta = 0
	var mov_acc := minf(acceleration * delta, absf(spd_delta)) * signf(spd_delta)
	spd += mov_acc
	if abs(spd) <= abs(target_spd): _aligning_enable = true
	
	state.linear_velocity = Vector2(spd, state.linear_velocity.y)
	

func jump(v: float):
	if(is_on_floor):
		set_axis_velocity(Vector2.UP * v * mass)
	

func _on_ground_state_changed(_is_on_floor: bool):
	if _is_on_floor: _aligning_enable = true
	
