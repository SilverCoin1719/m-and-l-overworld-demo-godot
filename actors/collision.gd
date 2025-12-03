class_name ActorCollision
extends Node


@export var raycast_size: int = 4

@export var actor: Actor

var room_collision: RoomCollision

## Get the height of a slope relative to the position inside the slope tile.
func get_slope_height(direction: Vector2i, position_in_tile: Vector2) -> float:
	match direction:
		Vector2i(-1, 0):
			return position_in_tile.x
		Vector2i(1, 0):
			return abs(position_in_tile.x - 32) - 16
		Vector2i(0, 1):
			return abs(position_in_tile.y - 32) - 16
		Vector2i(0, -1):
			return position_in_tile.y
		_:
			return 0


## Get the height of the closest floor below the actor.
func get_floor_height() -> float:
	var tile_below: RoomTile = room_collision.get_nearest_tile_below(actor.world_position, actor.get_collision_layer())
	var height: float = tile_below.layer * 16
	
	var position_in_tile: Vector2 = actor.world_position - Vector2(Vector2i(actor.world_position / 16) * 16)
	height += get_slope_height(tile_below.tile_data.get_custom_data(&"slope_dir"), position_in_tile)
	return height


## Check if a wall is in any direction.
func check_wall(direction: Vector2) -> bool:
	var collision_vector: Vector2 = direction.normalized() * raycast_size
	var new_pos: Vector2 = actor.world_position + collision_vector
	
	var tile_above: RoomTile = room_collision.get_nearest_tile_above(new_pos, actor.get_collision_layer())
	if is_instance_valid(tile_above.tile_data):
		## Floor tiles above the player create walls that stretch infinitely downwards until a ceiling gets in the way.
		if tile_above.tile_data.get_custom_data(&"floor"):
			return true
	
	var tile_below: RoomTile = room_collision.get_nearest_tile_below(new_pos, actor.get_collision_layer())
	if is_instance_valid(tile_below.tile_data):
		## Ceiling tiles below the player create walls that stretch infinitely upwards until a floor gets in the way.
		if tile_below.tile_data.get_custom_data(&"ceiling"):
			return true
		
		# oh god oh no slope checks D:
		#if tile_below.tile_data.get_custom_data(&"floor") and tile_below.tile_data.get_custom_data(&"slope_dir"):
	
	## No collisions detected
	return false


func check_ceiling() -> bool:
	return false
