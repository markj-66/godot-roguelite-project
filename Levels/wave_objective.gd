extends Node3D

const RANGED_ENEMY = preload("uid://d0l671aaonnqf")

signal finished

var all_enemies: Array[Enemy] = []

func _ready() -> void:
	for enemy in GlobalVars.get_enemy_count():
		var new_enemy = RANGED_ENEMY.instantiate() as Enemy
		all_enemies.append(new_enemy)
		
	var tween = create_tween()
	tween.tween_interval(2.5)
	for enemy in all_enemies:
		tween.tween_interval(1.0)
		tween.tween_callback(add_child.bind(enemy))
		enemy.defeated.connect(update_enemies.bind(enemy))

func update_enemies(enemy: Enemy) -> void:
	all_enemies.erase(enemy)
	if all_enemies.is_empty():
		finished.emit()
