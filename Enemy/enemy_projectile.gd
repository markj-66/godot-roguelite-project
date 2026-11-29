extends ShapeCast3D

@export var speed := 8.0
@export var damage := 5.0

@onready var timer: Timer = $Timer
@onready var attack_component: AttackComponent = $AttackComponent

func _physics_process(delta: float) -> void:
	global_position += global_basis.z * delta * speed
	attack_component.deal_damage(damage, Vector3.ZERO)
	if is_colliding():
		queue_free()

func _on_timer_timeout() -> void:
		queue_free()
