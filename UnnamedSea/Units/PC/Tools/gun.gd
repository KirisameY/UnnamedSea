extends "res://Units/PC/Tools/tool.gd"

const SPD = 1500.0

func _tool_equiped() -> void:
	pass

func _tool_removed() -> void:
	pass

func _tool_use() -> void:
	var rot = global_rotation
	var direction = Vector2.UP.rotated(rot)
	var v = character.linear_velocity.cross(direction)
	v = max(v, 0)
	v = sqrt(SPD*SPD + v*v)
	await get_tree().physics_frame
	character.linear_velocity = v * Vector2.LEFT.rotated(rot)
	if !character.is_on_floor and rot>=0: character._aligning_enable = false
	print(direction)
	print(v)
	pass
