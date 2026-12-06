extends Node
#There are Global variables to instert gui or anothers
# to call: GlobalVariables.example
var remain_blocks_inv = 32
var is_sticky_did_ground_pound
var remain_hp = 100
var timer_days = 0
var is_blocks_reached_limit
var timer_seconds = 0
var timer_minutes = 0
var timer_hours = 0
var frozen_level = 0
var is_sticky_on_ground
var is_sticky_dies = false
var is_sticky_fallen = false
func _process(delta: float) -> void:
	timer_seconds += delta * 20
	if timer_seconds >= 25:
		timer_seconds = 0
		timer_minutes += 1
	if timer_minutes >= 60:
		timer_hours += 1
		timer_minutes = 0
	if timer_hours == 24:
		timer_hours = 0
		timer_days += 1
	
