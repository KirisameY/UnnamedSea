@abstract
extends Node2D

const Character = preload("res://Units/character.gd")

var character : Character

func tool_equiped(chara: Character) -> void:
	character = chara
	_tool_equiped()

@abstract func _tool_equiped() -> void

func tool_removed() -> void:
	_tool_removed()
	character = null

@abstract func _tool_removed() -> void

func tool_use() -> void:
	_tool_use()

@abstract func _tool_use() -> void
