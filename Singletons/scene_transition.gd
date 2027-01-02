extends CanvasLayer

@onready var color_rect: ColorRect = $ColorRect

var player_cache: Player

func _ready() -> void:
	fade_out(create_tween())

func fade_out(tween: Tween) -> void:
	tween.tween_property(color_rect, "color:a", 0.0, 1.0)
	
func fade_in(tween: Tween) -> void:
	tween.tween_property(color_rect, "color:a", 1.0, 1.0)

func load_scene_path(path_in: String, args = {}) -> void:
	var player = get_tree().get_first_node_in_group("player")
	player.process_mode = Node.PROCESS_MODE_DISABLED
	
	var tween = create_tween()
	fade_in(tween)
	tween.tween_callback(
		func():
			player.reparent(self)
			player_cache = player
			get_tree().change_scene_to_file(path_in)
	)
	tween.tween_interval(0.5)
	fade_out(tween)
	
