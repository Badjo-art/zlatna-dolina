extends Area2D

signal skupljen(vrijednost: int)
@export var vrijednost: int = 10
var pokupljen := false

func _na_ulazak(tijelo: Node2D) -> void:
	if tijelo.is_in_group("igrac") and not pokupljen:
		pokupljen = true
		skupljen.emit(vrijednost)
		queue_free()
