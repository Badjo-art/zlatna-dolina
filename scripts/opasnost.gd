extends Area2D

signal pogodak

func _na_ulazak(tijelo: Node2D) -> void:
	if tijelo.is_in_group("igrac"):
		pogodak.emit()
