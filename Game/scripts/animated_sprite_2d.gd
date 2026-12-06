extends AnimatedSprite2D
func _process(delta: float) -> void:
	if Sloomba.sloomba_random_direction_picker == "GO_AHEAD":
		play("sloomba_right")
	if Sloomba.sloomba_random_direction_picker == "GO_BACK":
		play("sloomba_left")
