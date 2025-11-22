extends Node

# Simple score manager — emits a signal when the score changes.
signal score_changed(new_score)

var score: int = 0

func add_point() -> void:
	score += 1
	print(score)
	emit_signal("score_changed", score)


func _unhandled_input(event: InputEvent) -> void:
	# Restart the current scene when the player presses R or the `restart` action (if defined).
	var restart_pressed := false

	if Input.is_action_just_pressed("restart"):
		restart_pressed = true

	if event is InputEventKey and event.pressed and not event.echo:
		# Use the unicode codepoint to detect 'R' or 'r' reliably across versions.
		var u := 0
		if "unicode" in event:
			u = event.unicode
		# ord('R') == 82, ord('r') == 114
		if u == ord("R") or u == ord("r"):
			restart_pressed = true

	if restart_pressed:
		print("GameManager: restart requested")
		get_tree().reload_current_scene()
