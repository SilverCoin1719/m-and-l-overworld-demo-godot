class_name Character
extends Actor


var velocity: Vector3 = Vector3.ZERO
var movement_speed: float = walk_speed

@export var walk_speed: float = 1.7
@export var run_speed: float = 3.2
@export var acceleration: float = 0.02
@export var deceleration: float = 0.1
@export var jump_power: float = 5.2

@export var input: InputManager
@export var camera_center: Marker2D


func _physics_tick() -> void:
	if WorldMachine.menu_is_open:
		return
	
	if z_position > collision.get_floor_height():
		velocity.z = max(velocity.z - 0.5, -7)
	
	if z_position + velocity.z <= collision.get_floor_height():
		velocity.z = 0
		z_position = collision.get_floor_height()

	if Input.is_action_just_pressed(&"jump") and z_position == collision.get_floor_height():
		velocity.z = jump_power
	
	if Input.is_action_pressed(&"run"):
		movement_speed = move_toward(movement_speed, run_speed, acceleration)
	else:
		movement_speed = move_toward(movement_speed, walk_speed, deceleration)
	
	var direction: Vector2 = input.get_normalized_direction()
	if direction:
		velocity.x = direction.x * movement_speed
		velocity.y = direction.y * movement_speed
	else:
		velocity.x = move_toward(velocity.x, 0, walk_speed)
		velocity.y = move_toward(velocity.y, 0, walk_speed)
	
	# Check for walls here
	if collision.check_wall(Vector2.RIGHT * input.get_direction().x):
		velocity.x = 0
	
	if collision.check_wall(Vector2.DOWN * input.get_direction().y):
		velocity.y = 0
	
	world_position.x += velocity.x
	world_position.y += velocity.y
	z_position += velocity.z
