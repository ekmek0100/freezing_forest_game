extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.name == "sticky" or body.is_in_group("sticky"):
		GlobalVariables.remain_hp -= 100
		$Audio_hurt2.play()
		GlobalVariables.is_sticky_fallen = true
	else:
		GlobalVariables.is_sticky_fallen = false
	if GlobalVariables.remain_hp == 0 and GlobalVariables.is_sticky_fallen == true :
		await get_tree().create_timer(0.5).timeout
		GlobalVariables.remain_hp = 100
		GlobalVariables.is_sticky_fallen = false
		
		
		
	if GlobalVariables.remain_hp == 0:
		GlobalVariables.is_sticky_dies = true

	else:
		GlobalVariables.is_sticky_dies = false
		pass
