extends Node2D

var left_blocks = GlobalVariables.remain_blocks_inv 
@export var grid_size: int = 64
@export var block_scale: float = 1

var block_texture = load("res://textures/blocks/ff_game_main_soil_with_snow.png") # Görsel burada // umm... what? -bluescreen

func _unhandled_input(event):
	if GlobalVariables.remain_blocks_inv >= 32:
		GlobalVariables.remain_blocks_inv = 32
		GlobalVariables.is_blocks_reached_limit = true
	else:
		GlobalVariables.is_blocks_reached_limit = false
		
	if event is InputEventMouseButton and event.pressed and GlobalVariables.remain_blocks_inv >= 1 and event.button_index == MOUSE_BUTTON_LEFT:
		var mouse_pos = get_global_mouse_position()
		GlobalVariables.remain_blocks_inv -= 1
		var snapped_pos = Vector2(
			floor(mouse_pos.x / grid_size) * grid_size + (grid_size / 2.0),
			floor(mouse_pos.y / grid_size) * grid_size + (grid_size / 2.0)
		)
		place_block(snapped_pos)

func place_block(pos: Vector2):
	if block_texture:
		var new_block = StaticBody2D.new()
		new_block.input_pickable = true
		
		var new_sprite = Sprite2D.new()
		new_sprite.texture = block_texture
		new_sprite.scale = Vector2(block_scale, block_scale)
		new_sprite.centered = true
		new_block.add_child(new_sprite)
		
		var collision_shape = CollisionShape2D.new()
		var rect_shape = RectangleShape2D.new()
		rect_shape.size = block_texture.get_size() * block_scale
		collision_shape.shape = rect_shape
		new_block.add_child(collision_shape)
		
		get_parent().add_child(new_block)
		new_block.global_position = pos
		new_block.input_event.connect(func(_viewport, event, _shape_idx):
			if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT:
				new_block.queue_free()
				GlobalVariables.remain_blocks_inv += 1
		)
