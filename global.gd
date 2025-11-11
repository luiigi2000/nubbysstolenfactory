extends Node2D

var points = [2,2,2,2,2,2,2,2,2,2]
var temp_points = []
var lives := 5
var goal := 8
var score := 0
var clones = []
var peg_info = {
	1: Color.YELLOW,
	2: Color.ORANGE,
	4: Color.RED,
	8: Color.PURPLE,
	16: Color.BLUE,
	32: Color.PINK
}
