extends Control

func _ready() -> void:
	get_tree().paused = false
	$Sredina/Panel/Rub/Sadrzaj/Pocetak.grab_focus()

func _na_pocetak() -> void:
	get_tree().change_scene_to_file("res://scenes/razina.tscn")

func _na_izlaz() -> void:
	get_tree().quit()
