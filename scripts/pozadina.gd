extends Node2D

func _draw() -> void:
	draw_rect(Rect2(0, 0, 960, 540), Color("254654"))
	for i in range(12):
		var boja := Color("254654").lerp(Color("638d83"), float(i) / 11.0)
		draw_rect(Rect2(0, i * 45, 960, 46), boja)
	draw_circle(Vector2(760, 150), 55, Color("e8b86f"))
	draw_colored_polygon(PackedVector2Array([Vector2(0, 380), Vector2(120, 195), Vector2(210, 305), Vector2(340, 140), Vector2(530, 380), Vector2(690, 235), Vector2(960, 385), Vector2(960, 540), Vector2(0, 540)]), Color("416c6a"))
	draw_colored_polygon(PackedVector2Array([Vector2(0, 425), Vector2(165, 310), Vector2(310, 420), Vector2(480, 260), Vector2(625, 425), Vector2(810, 315), Vector2(960, 425), Vector2(960, 540), Vector2(0, 540)]), Color("315859"))
	for i in range(12):
		var x := float(i * 83 + 20)
		var y := float(430 + (i % 3) * 10)
		draw_rect(Rect2(x - 3, y - 25, 6, 40), Color("244546"))
		draw_colored_polygon(PackedVector2Array([Vector2(x - 22, y), Vector2(x, y - 65), Vector2(x + 22, y)]), Color("244546"))
