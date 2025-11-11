extends RigidBody2D

# SEE IF YOU CAN CREATE A GRADIENT TEXTURE SO I DONT HAVE TO MAKE SEPARATE IMAGES, JUST REGULAR BALL WITH NUMBER AND COLOR FROM {color:..., number:...}
func _ready() -> void:
	$"../PanelContainer/Goal".text = str(Global.goal)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if position.y > get_viewport_rect().size.y:
		if Global.score >= Global.goal:
			var testing = []
			for i in Global.clones:
				if i:
					testing.push_front(i.get_meta("Points"))
			var groups = {}
			var results = []
			for i in testing:
				if groups.has(i):
					groups[i].append(i)
				else:
					groups[i] = [i]
			for i in groups:
				for val in range(0, len(groups[i]), 2):
					if val + 1 < len(groups[i]):
						results.push_front(groups[i][val]+groups[i][val+1])
					else:
						results.push_front(groups[i][val])
			Global.points.clear()
			Global.points = results
			Global.goal *= 1.25
		else:
			Global.lives -= 1
			for i in Global.temp_points:
				if i in Global.points:
					Global.points.erase(i)
		Global.score = 0	
		get_tree().reload_current_scene()
		
