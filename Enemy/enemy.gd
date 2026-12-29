extends CharacterBody3D
class_name Enemy

@export var base_speed := 3.5
@export var stun_state: EnemyState
@export var defeat_state: EnemyState
@export var mesh_mount: Node3D

@onready var animation_tree: AnimationTree = $AnimationAnchor/AnimatedEnemy/Enemy_Medium/AnimationTree
@onready var state_machine: StateMachine = $StateMachine
@onready var collision_shape_3d: CollisionShape3D = $CollisionShape3D
@onready var player: Player = get_tree().get_first_node_in_group("player")
@onready var navigation_agent_3d: NavigationAgent3D = $NavigationAgent3D

func _ready() -> void:
	await get_tree().create_timer(1.0).timeout
	global_position = NavigationServer3D.map_get_random_point(
		get_world_3d().navigation_map,
		1,
		true
	)
	
func _on_health_component_health_changed(value: Variant) -> void:
	state_machine.state.finished.emit(stun_state.name)

func _on_health_component_defeat() -> void:
	state_machine.state.finished.emit(defeat_state.name)
	collision_shape_3d.set_deferred("disabled", true)

func distance_to_player() -> float:
	return global_position.distance_to(player.global_position)
