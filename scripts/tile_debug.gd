extends Node2D

# Debug helper: click on a tile while running the game to print its cell and tile id.
# Attach this to the root Game node (it will look for a child named "TileMap").

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var tilemap: TileMap = get_node_or_null("TileMap") as TileMap
		if not tilemap:
			print("TileDebug: TileMap node not found in scene")
			return

		# event.position is in global coordinates for root Node2D when attached to scene root
		var world_pos: Vector2 = event.position
		# 'world_to_map' may not be available in all TileMap implementations/versions.
		# Convert world_pos -> local TileMap coords then to cell indices using cell_size.
		var local_pos: Vector2 = tilemap.to_local(world_pos)
		var cs: Vector2 = tilemap.cell_size
		var cell_float: Vector2 = local_pos / cs
		var cell: Vector2i = Vector2i(floor(cell_float.x), floor(cell_float.y))
		var tile_id: int = tilemap.get_cellv(cell)
		print("TileDebug: world_pos=", world_pos, "cell=", cell, "tile_id=", tile_id)
