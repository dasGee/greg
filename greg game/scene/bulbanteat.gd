extends interact

func _interacted():
	super()
	g.health+=10
	$"../WoodenNetSpin".play()
	$"../AnimatedSprite2D".play("eaten")
	$"../PointLight2D".queue_free()
	queue_free()
