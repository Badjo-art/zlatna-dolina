@tool
extends StaticBody2D

@export var dimenzije := Vector2(100, 20):
	set(vrijednost):
		dimenzije = vrijednost
		queue_redraw()

func _draw() -> void:
	var pocetak := -dimenzije / 2.0
	draw_rect(Rect2(pocetak, dimenzije), Color("263c41"))
	draw_rect(Rect2(pocetak, Vector2(dimenzije.x, 8)), Color("74b79a"))
	draw_rect(Rect2(pocetak + Vector2(0, 8), Vector2(dimenzije.x, 5)), Color("3c786d"))
	for i in range(8, int(dimenzije.x) - 5, 28):
		draw_rect(Rect2(pocetak + Vector2(i, 15), Vector2(10, 3)), Color("395052"))
