extends Node2D

var cur_level: int = 1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	$AudioStreamPlayer.playing = PlayerInfo.music_on
	$GameTimer.start(60)
	$Camera2D.position = $CameraBasePosition.position
	
	for platform in $DeadlyPlatforms.get_children():
		platform.player_hit.connect($Player.reset_player_pos)
		
	$MovingPlatforms/AnimationPlayer1.play("platform_move") 
	$MovingPlatforms/AnimationPlayer2.play("platform_move")



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	if $GameTimer.is_stopped() == false:
		$CanvasLayer/TimerLabel.text = str(roundf($GameTimer.time_left * 100)/100)
	
	# Move camera up
	if $Player.position.x > $Camera2D.position.x + 480 and cur_level < 6:
		cur_level += 1
		if PlayerInfo.accessible_mode == false:
			$CPUOPTIMISER3000.lag_factor += 1
		$Camera2D.position.x += 960
	if cur_level == 6:
		win()


func _on_game_timer_timeout() -> void:
	fail()



func win() -> void:
	cur_level = 10
	$WinLabel.text = "You completed the game in " + str(60.0 - roundf($GameTimer.time_left * 100)/100) + " seconds!!!!!"
	$GameTimer.stop()
	await get_tree().create_timer(3).timeout
	$CPUOPTIMISER3000.lag_factor += 1
	await get_tree().create_timer(3).timeout
	$CPUOPTIMISER3000.lag_factor += 1
	await get_tree().create_timer(3).timeout
	$CPUOPTIMISER3000.lag_factor += 1
	await get_tree().create_timer(3).timeout
	$CPUOPTIMISER3000.lag_factor += 1
	await get_tree().create_timer(3).timeout
	$CPUOPTIMISER3000.lag_factor += 1
	$WinLabel.text = "Woah you have a good device"
	$OtherLabel.text = "Goodbye for real though"
	await get_tree().create_timer(2).timeout
	$CPUOPTIMISER3000.lag_factor += 500
	
func fail() -> void:
	$CanvasLayer/TimesUpLabel.show()
	$GameTimer.stop()
	$CPUOPTIMISER3000.lag_factor = 0
	await get_tree().create_timer(5).timeout
	get_tree().change_scene_to_file("res://main_menu/main_menu.tscn")
