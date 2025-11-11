extends Node2D


var length := 5;
var indexes = range(25)
var new_indexes = []
var size := 10
var pos := Vector2(75,300)
var positions = []
var line = Line2D.new()
var line_debounce = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	peg_setup()
	draw_lives()
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT) and line_debounce:
		line.clear_points()
		line.add_point($Ball.position)
		line.add_point(get_global_mouse_position())
		add_child(line)
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			$Ball.freeze = false
			$Ball.apply_impulse(($Ball.position-line.get_point_position(1)) * -3.5)
			line_debounce = false
	else:
		line.clear_points()

func peg_setup():
	$Ball.position = Vector2(randi_range(0, get_viewport_rect().size.x), 27)
	$Ball.freeze = true
	indexes.shuffle()
	Global.points.shuffle()
	for i in len(Global.points):
		new_indexes.push_front(indexes[i])
	var two_count = randi_range(3,10)
	for i in range(25):
		if i not in new_indexes and two_count>=0:
			Global.points.append(2)
			Global.temp_points.append(2)
			new_indexes.insert(randi_range(0,len(new_indexes)), i)
			two_count-=1
	print(new_indexes)
	
	var count = 0
	var point_index = 0
	for w in length:
		for h in length:
			if new_indexes.has(count):
				var clone = $Peg.duplicate()
				clone.position = pos
				clone.set_meta("Points", Global.points[point_index])
				if Global.peg_info.has(clone.get_meta("Points")):
					clone.get_node("MeshInstance2D").modulate = Global.peg_info[clone.get_meta("Points")]
					clone.get_node("Label").text = str(clone.get_meta("Points"))
				add_child(clone)
				Global.clones.push_front(clone)
				pos.x += size + (size * 5)
				point_index+=1
			if count != 24:
				count+=1
		pos.x = 75
		pos += Vector2(0, size + (size * 5))
	
func draw_lives():
	var siz = 35
	pos = Vector2(get_viewport_rect().size.x - (Global.lives * siz) + (2*Global.lives), siz/2)
	
	for i in Global.lives:
		var mesh = MeshInstance2D.new()
		mesh.mesh = SphereMesh.new()
		mesh.scale = Vector2(siz,siz)

		#I had to use chatgpt for this part :(
		var shader = Shader.new()
		shader.code = """
		shader_type canvas_item;
		uniform vec4 color : source_color = vec4(0.0, 0.0, 0.0, 1.0);
		void fragment() {
		    COLOR = color;
		}
		"""

		var mat = ShaderMaterial.new()
		mat.shader = shader
		mesh.material = mat

		mesh.position = pos
		add_child(mesh)
		pos.x += (siz+2)
