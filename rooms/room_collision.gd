class_name RoomCollision
extends Node2D


## Gets all the tiles in a z column at the given position.
func get_tile_stack_at(pos: Vector2) -> Array[RoomTile]:
	var tile_stack: Array[RoomTile]
	
	for layer in get_children():
		var tile_coord: Vector2i = layer.local_to_map(pos)
		tile_stack.append(RoomTile.new(layer.get_cell_tile_data(tile_coord), layer.get_layer()))
	
	return tile_stack

## Gets the nearest tile below the position, including the center layer.
func get_nearest_tile_below(world_pos: Vector2, z_pos: float) -> RoomTile:
	var tile_stack: Array[RoomTile] = get_tile_stack_at(world_pos)
	var center_layer: int = z_pos / 16
	
	if center_layer < 0:
		return RoomTile.new(null, 0)
	
	var bottom_half: Array[RoomTile] = tile_stack.slice(0, center_layer + 1)
	bottom_half.reverse()
	
	for tile in bottom_half:
		if tile.tile_data:
			return tile
	
	return RoomTile.new(null, 0)

## Gets the nearest tile above the position, not including the center layer.
func get_nearest_tile_above(world_pos: Vector2, z_pos: float) -> RoomTile:
	var tile_stack: Array[RoomTile] = get_tile_stack_at(world_pos)
	var center_layer: int = z_pos / 16
	
	if center_layer < 0:
		return RoomTile.new(null, 0)
	
	var top_half: Array[RoomTile] = tile_stack.slice(center_layer + 1, tile_stack.size())
	
	for tile in top_half:
		if tile.tile_data:
			return tile
	
	return RoomTile.new(null, 0)
