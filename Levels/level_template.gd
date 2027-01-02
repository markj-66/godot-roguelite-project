extends Node3D

@onready var player: Player = $Player

func _ready() -> void:
	if SceneTransition.player_cache:
		var player_spawn_point = player.global_position
		player.queue_free()
		SceneTransition.player_cache.reparent(self)
		SceneTransition.player_cache.global_position = player_spawn_point
		SceneTransition.player_cache.process_mode = Node.PROCESS_MODE_INHERIT
