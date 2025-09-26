extends "res://Units/character.gd"

const Tool = preload("res://Units/PC/Tools/tool.gd")

var tool: Tool:
	set(value):
		tool = value
		value.tool_equiped(self)

const JUMP_VELOCITY = 1800.0

func _ready():
	super()
	tool = $Model/ToolHand/Gun
	

func _physics_process(delta: float):
	super(delta)
	
	# move
	move_dir = Input.get_axis("control_left", "control_right")
	
	# direction
	const right_transform = Transform2D(Vector2.RIGHT, Vector2.DOWN, Vector2.ZERO)
	const left_transform = Transform2D(Vector2.LEFT, Vector2.DOWN, Vector2.ZERO)
	var mouse_dir := get_global_mouse_position() - global_position
	if mouse_dir.x > 2: $Model.transform = right_transform
	elif mouse_dir.x < 2: $Model.transform = left_transform
	# tool dir
	var tool_r = ($Model.get_local_mouse_position() - $Model/ToolHand.position).angle()
	$Model/ToolHand.rotation = tool_r

func _unhandled_input(event):
	var handled := true
	
	if event.is_action_pressed("control_fire"):
		tool.tool_use()
	elif event.is_action_pressed("control_jump"):
		get_tree().physics_frame.connect(jump.bind(JUMP_VELOCITY), CONNECT_ONE_SHOT)
	else:
		handled = false
	
	if(handled): get_viewport().set_input_as_handled()
