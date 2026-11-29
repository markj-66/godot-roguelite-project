extends State
class_name EnemyState

@export var enemy: Enemy

func core_movement(speed: float, direction: Vector3) -> void:
	if direction:
		enemy.velocity.x = direction.x * speed
		enemy.velocity.z = direction.z * speed
	else:
		enemy.velocity.x = move_toward(enemy.velocity.x, 0.0, speed)
		enemy.velocity.z = move_toward(enemy.velocity.z, 0.0, speed)

func look_at_player() -> void:
	look_at_target(enemy.player.global_position)

func look_at_target(target: Vector3) -> void:
	target.y = enemy.mesh_mount.global_position.y
	enemy.mesh_mount.look_at(target, Vector3.UP, true)
