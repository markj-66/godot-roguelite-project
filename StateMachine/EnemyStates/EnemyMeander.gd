extends EnemyState

@export var attack_state: EnemyState
@export var attack_range := 4.0

func enter(_previous_state_path: String, _data := {}) -> void:
	enemy.animation_tree.change_immediate("WalkSpace")
	enemy.animation_tree.blend_target = 1.0
	var target = NavigationServer3D.map_get_random_point(
		enemy.get_world_3d().navigation_map,
		1,
		true
	)
	enemy.navigation_agent_3d.target_position = target

func physics_update(_delta: float) -> void:
	if enemy.navigation_agent_3d.is_target_reached() or enemy.distance_to_player() <= attack_range:
		look_at_player()
		finished.emit(attack_state.name)
		return
	var destination = enemy.navigation_agent_3d.get_next_path_position()
	var local_direction = destination - enemy.global_position
	var direction = local_direction.normalized()
	core_movement(enemy.base_speed, direction)
	look_at_target(destination)
	enemy.move_and_slide()
