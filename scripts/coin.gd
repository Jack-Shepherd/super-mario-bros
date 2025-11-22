extends Area2D

@onready var game_manager = null

func _ready() -> void:
	# GameManager lives at the scene root in `game.tscn` (Game/GameManager).
	# Look it up at runtime so this coin can be instanced anywhere in the scene tree.
	print("Looking for GameManager...")
	var current_scene = get_tree().get_current_scene()
	if current_scene and current_scene.has_node("GameManager"):
		game_manager = current_scene.get_node("GameManager")
	else:
		# As a fallback try to find it anywhere in the tree.
		game_manager = get_tree().get_root().find_node("GameManager", true, false)

func _on_body_entered(_body: Node2D) -> void:
	if game_manager:
		game_manager.add_point()
		print("Point added!")
	else:
		push_error("Coin: GameManager node not found — cannot add point")

	# play pickup sound if available, wait a short moment so it starts playing
	if has_node("AudioStreamPlayer"):
		var player = $AudioStreamPlayer
		if player.stream:
			player.play()
			# wait a short time to allow the sound to start before freeing the node
			await get_tree().create_timer(0.12).timeout

	queue_free()
