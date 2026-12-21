
extends Node2D

@export var camera: Camera2D

func _process(_delta: float) -> void:
	if camera == null:
		return

	global_position.x = camera.global_position.x
