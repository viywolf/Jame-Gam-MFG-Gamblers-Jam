extends Node2D

var cur_level: int = 1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$GameTimer.start(60)
	$Camera2D.position = $CameraBasePosition.position
	
	for platform in $DeadlyPlatforms.get_children():
		platform.player_hit.connect($Player.reset_player_pos)
		
	$MovingPlatforms/AnimationPlayer1.play("platform_move") 
	$MovingPlatforms/AnimationPlayer2.play("platform_move")



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	# Move camera up
	if $Player.position.x > $Camera2D.position.x + 480 and cur_level < 6:
		cur_level += 1
		$Camera2D.position.x += 960
	if cur_level == 6:
		win()


func _on_game_timer_timeout() -> void:
	fail()



func win() -> void:
	pass
	
	
func fail() -> void:
	pass
