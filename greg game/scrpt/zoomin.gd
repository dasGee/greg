extends Area2D
func _physics_process(delta: float) -> void:
	if has_overlapping_bodies():
		get_tree().current_scene.camear.enabled = false
		$"../Camera2D".enabled = true
	else:
		$"../Camera2D".enabled = false
		get_tree().current_scene.camear.enabled = true
