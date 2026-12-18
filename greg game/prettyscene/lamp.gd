@tool
extends Node2D
@export var color = Color(1.0, 1.0, 1.0, 1.0)
@export var rot = false
#
func _ready():
	if rot==true:
		rotation_degrees=randi_range(0,360)
		$PointLight2D.global_rotation=0
	if color == Color(1.0, 1.0, 1.0, 1.0):
		$PointLight2D.color = modulate
	else:
		$PointLight2D.color=color
