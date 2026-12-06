extends CharacterBody2D

## simple player controler

@export var speed := 300. ## player's speed
@export var jump_velocity := 750. ## player's jump velocity
@export var ground_pound_velocity := 1500. ## the velcoity for pounding
@export var sprint_speed_multipler := 1.5 ## print multipler

func _physics_process(delta: float) -> void:
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	handle_movement(delta)
	
	move_and_slide()
	
	if GlobalVariables.is_sticky_fallen == true: # reset player's position if fallen
		global_position = Vector2(0, -256)


## handles the player's movement
func handle_movement(delta: float):
	var current_speed := speed # base speed
	
	if Input.is_action_pressed("movement_sprint"): current_speed *= sprint_speed_multipler # sprinting
	
	if Input.is_action_just_pressed("movement_jump") and is_on_floor(): # if jump button pressed, jump
		velocity.y = -jump_velocity
	
	var input_vector := Input.get_axis("movement_left", "movement_right") # get input vector ( left <-> right )
	velocity.x = input_vector * current_speed # multiply speed by player's input_vector
	
	$Texture.flip_h = input_vector>0 # flip texture
	
	if Input.is_action_just_pressed("movement_pound") and not is_on_floor(): # if pound just got clicked ( i am NOT even going to touch this, sincerly bluescreen )
		velocity.y = ground_pound_velocity
		GlobalVariables.is_sticky_did_ground_pound = true
	else:
		GlobalVariables.is_sticky_did_ground_pound = false
	if is_on_floor():
		GlobalVariables.is_sticky_on_ground = true
	else:
		GlobalVariables.is_sticky_on_ground = false
