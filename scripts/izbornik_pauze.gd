extends Control

signal nastavak
signal povratak

func otvori() -> void:
	show()
	$Sredina/Panel/Rub/Sadrzaj/Nastavak.grab_focus()

func _input(event: InputEvent) -> void:
	if visible and event.is_action_pressed("ui_cancel") and not event.is_echo():
		get_viewport().set_input_as_handled()
		nastavak.emit()

func _na_nastavak() -> void:
	nastavak.emit()

func _na_izbornik() -> void:
	povratak.emit()
