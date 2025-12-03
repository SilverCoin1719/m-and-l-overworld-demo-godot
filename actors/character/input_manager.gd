class_name InputManager
extends Node


var direction: Vector2i = Vector2i.ZERO


func _unhandled_input(event: InputEvent) -> void:
	# X direction
	if event.is_action_pressed(&"left"):
		direction.x = -1
	elif event.is_action_pressed(&"right"):
		direction.x = 1
	
	if event.is_action_released(&"left"):
		if Input.is_action_pressed(&"right"):
			direction.x = 1
		else:
			direction.x = 0
	
	if event.is_action_released(&"right"):
		if Input.is_action_pressed(&"left"):
			direction.x = -1
		else:
			direction.x = 0
	
	# Y direction
	if event.is_action_pressed(&"up"):
		direction.y = -1
	elif event.is_action_pressed(&"down"):
		direction.y = 1
	
	if event.is_action_released(&"up"):
		if Input.is_action_pressed(&"down"):
			direction.y = 1
		else:
			direction.y = 0
	
	if event.is_action_released(&"down"):
		if Input.is_action_pressed(&"up"):
			direction.y = -1
		else:
			direction.y = 0


func get_direction() -> Vector2i:
	return direction


func get_normalized_direction() -> Vector2:
	return Vector2(direction).normalized()
