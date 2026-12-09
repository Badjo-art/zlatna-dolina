extends Control

signal ponovna_igra
signal povratak

func prikazi(pobjeda: bool, bodovi: int) -> void:
	$Sredina/Panel/Rub/Sadrzaj/Naslov.text = "Pobjeda!" if pobjeda else "Poraz!"
	$Sredina/Panel/Rub/Sadrzaj/Opis.text = "Osvojeni bodovi: %d" % bodovi
	show()
	$Sredina/Panel/Rub/Sadrzaj/Ponovno.grab_focus()

func _na_ponovno() -> void:
	ponovna_igra.emit()

func _na_izbornik() -> void:
	povratak.emit()
