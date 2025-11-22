extends CanvasLayer

@onready var label = $Label

func _ready() -> void:
    # Find GameManager in the current scene and connect to its score_changed signal.
    var current_scene = get_tree().get_current_scene()
    var gm = null
    if current_scene and current_scene.has_node("GameManager"):
        gm = current_scene.get_node("GameManager")
    else:
        gm = get_tree().get_root().find_node("GameManager", true, false)

    if gm:
        # initialize display
        label.text = "Score: %d" % gm.score
        # connect to future updates
        if not gm.is_connected("score_changed", Callable(self, "_on_score_changed")):
            gm.connect("score_changed", Callable(self, "_on_score_changed"))
    else:
        push_error("HUD: GameManager not found — score will not update")

func _on_score_changed(new_score: int) -> void:
    label.text = "Score: %d" % new_score
