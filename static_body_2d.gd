extends StaticBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()



func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		if get_meta("Points")/2 <= 0:
			Global.score += 1
		else:
			Global.score += get_meta("Points")/2
		set_meta("Points", get_meta("Points")/2)
		if get_meta("Points") != 0:
			$MeshInstance2D.modulate = Global.peg_info[get_meta("Points")]
		$Label.text = str(get_meta("Points"))
		$"../PanelContainer/Score".text = str(Global.score)
		if get_meta("Points") <= 0:
			queue_free()
	
