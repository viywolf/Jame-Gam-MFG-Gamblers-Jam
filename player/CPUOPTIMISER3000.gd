## This script lags the game :)
extends Node2D

@onready var label: Label = $Label

var very_important_array: Array

var array_that_keeps_track_of_pixels_on_the_screen_so_the_label_doesnt_go_to_the_same_pixel_twice: Array[Vector2]

var lag_factor: int = 0


func _ready() -> void:
	if PlayerInfo.accessible_mode == false:
		lag_factor = 11


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if PlayerInfo.lag_on == false:
		return
		
	print(delta)
	
	# 11
	# 12
	# 13
	# 14
	# 15
	# 16
	# The limit is 16
	
	label.position = find_new_position_to_travel_to()
	very_important_array.push_back(label.position)
	for k in range(lag_factor):
		var random_index = randi_range(0, very_important_array.size() - 1)
		for i in range(random_index):
			for j in range(very_important_array.size()):
				if j == i:
					very_important_array.push_back(very_important_array[j])
					
					
	if very_important_array.size() == 0:
		very_important_array.push_back("The array was empty :(")
					
	very_important_array.push_back(label.position * very_important_array.pick_random())
					
					
	var elements_to_delete: Array
					
	for k in range(lag_factor):
		var random_index = randi_range(0, very_important_array.size() - 1)
		for i in range(random_index):
			for j in range(very_important_array.size()):
				if j == i:
					elements_to_delete.push_back(very_important_array[j])
					
					
	for i in range(elements_to_delete.size()):
		very_important_array.erase(elements_to_delete[i])
	



func find_new_position_to_travel_to() -> Vector2:
	
	while has_position_been_visited(label.position) == true:
		label.position.x += randi_range(-1, 1)
		label.position.y += randi_range(-1, 1)
	
	array_that_keeps_track_of_pixels_on_the_screen_so_the_label_doesnt_go_to_the_same_pixel_twice.push_back(label.position)
	return label.position



func has_position_been_visited(pos_to_check: Vector2) -> bool:
	for pos: Vector2 in array_that_keeps_track_of_pixels_on_the_screen_so_the_label_doesnt_go_to_the_same_pixel_twice:
		if pos == pos_to_check:
			return true
			
	return false
