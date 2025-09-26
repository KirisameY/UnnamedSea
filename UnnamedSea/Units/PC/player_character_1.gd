extends CharacterBody2D


const SPEED = 1200.0
const JUMP_VELOCITY = -1800.0


@onready var tool: Tool:
	set(value):
		tool = value
		value.tool_equiped(self)
		print(111)

func _ready():
	tool = $ToolHand/Gun

func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("control_jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# handle movement
	var mov_dir = Input.get_axis("control_left", "control_right")
	var mov_v = Vector2.ZERO
	if mov_dir:
		mov_v.x = mov_dir * SPEED
	
	move_and_slide()
	move_and_collide(mov_v * delta)
	
	# handle direction
	var mouse_dir = get_global_mouse_position() - global_position
	if mouse_dir.x > 0.001: transform = Transform2D(Vector2.RIGHT, Vector2.DOWN, position)
	elif mouse_dir.x < -0.001: transform = Transform2D(Vector2.LEFT, Vector2.DOWN, position)


func  _unhandled_input(event):
	if event.is_action_pressed("control_fire"):
		tool.tool_use()
