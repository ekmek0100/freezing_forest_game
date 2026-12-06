extends CharacterBody2D

var sloomba_random_direction_picker
const SPEED = 200
const JUMP_VELOCITY = -450
var sloomba_random_direction = ["JUMP", "GO_AHEAD", "GO_BACK"]
var sayac = 0.0
func _physics_process(delta: float) -> void:
	sayac += delta
	if sayac >= 1.0:
		sloomba_random_direction_picker = sloomba_random_direction.pick_random()
		sayac = 0.0
	if not is_on_floor():
		velocity += get_gravity() * delta
		

	
	if sloomba_random_direction_picker == "JUMP" and is_on_floor():
		velocity.y = JUMP_VELOCITY
	if sloomba_random_direction_picker == "GO_AHEAD":
		velocity.x = SPEED
	if sloomba_random_direction_picker == "GO_BACK":
		velocity.x = -SPEED
	move_and_slide()
