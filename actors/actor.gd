class_name Actor
extends Node2D

## Z position in faux-3D world.
@export var z_position: float = 0

## Height of the actor.
@export var z_height: float = 24

## Collision handler for the actor.
@export var collision: ActorCollision
## Shadow sprite.
@export var shadow: Sprite2D

## Position in the faux-3D world looking top down.
var world_position: Vector2 = Vector2.ZERO


func _physics_process(_delta: float) -> void:
	_physics_tick()
	
	position.x = world_position.x
	position.y = world_position.y - z_position
	
	shadow.global_position = world_position - Vector2(0, collision.get_floor_height())


func _physics_tick() -> void:
	pass


func get_collision_layer() -> int:
	return z_position / RoomCollisionLayer.LAYER_HEIGHT
