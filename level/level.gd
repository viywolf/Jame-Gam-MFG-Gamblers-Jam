extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Camera2D.position = $CameraBasePosition.position
	
	for platform in $DeadlyPlatforms.get_children():
		platform.player_hit.connect($Player.reset_player_pos)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $Player.position.x > $Camera2D.position.x + 480:
		$Camera2D.position.x += 960
