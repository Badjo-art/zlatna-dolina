extends Node

# Autoload: zvuk nije dijete novcica ili razine, pa nastavlja nakon brisanja i pauze.
const ZVUKOVI = {
	"skok": preload("res://assets/skok.wav"),
	"novcic": preload("res://assets/novcic.wav"),
	"gubitak": preload("res://assets/gubitak.wav"),
	"pobjeda": preload("res://assets/pobjeda.wav"),
	"poraz": preload("res://assets/poraz.wav")
}
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func pusti(naziv: String) -> void:
	var player := AudioStreamPlayer.new()
	player.stream = ZVUKOVI[naziv]
	player.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(player)
	player.finished.connect(player.queue_free)
	player.play()
