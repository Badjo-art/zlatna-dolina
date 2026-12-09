extends Node2D

# Svi bodovi, zivoti i tijek igre nalaze se ovdje.
var bodovi := 0
var zivoti := 3
var zavrseno := false
var obrada_pogotka := false
var pocetak: Vector2

@onready var igrac = $Igrac
@onready var hud = $HUD
@onready var pauza = $Izbornici/Pauza
@onready var kraj = $Izbornici/Kraj

func _ready() -> void:
	get_tree().paused = false
	pocetak = igrac.global_position
	for novcic in $Novcici.get_children():
		novcic.connect("skupljen", _na_novcic)
	for opasnost in $Opasnosti.get_children():
		opasnost.connect("pogodak", _na_pogodak)
	$Cilj.connect("dosegnut", _na_cilj)
	igrac.skocio.connect(_na_skok)
	pauza.nastavak.connect(_nastavi)
	pauza.povratak.connect(_glavni_izbornik)
	kraj.ponovna_igra.connect(_ponovno)
	kraj.povratak.connect(_glavni_izbornik)
	hud.osvjezi(bodovi, zivoti)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and not event.is_echo() and not zavrseno:
		get_viewport().set_input_as_handled()
		get_tree().paused = true
		pauza.otvori()

func _na_skok() -> void:
	Zvuk.pusti("skok")

func _na_novcic(vrijednost: int) -> void:
	if zavrseno or obrada_pogotka:
		return
	bodovi += vrijednost
	Zvuk.pusti("novcic")
	hud.osvjezi(bodovi, zivoti)

func _na_pogodak() -> void:
	if zavrseno or obrada_pogotka:
		return
	obrada_pogotka = true
	# Signal Area2D dolazi tijekom fizike. Promjenu polozaja odgadamo.
	obradi_pogotak.call_deferred()
	
func obradi_pogotak() -> void:
	if zavrseno:
		return
	zivoti -= 1
	if zivoti > 0:
		Zvuk.pusti("gubitak")
	hud.osvjezi(bodovi, zivoti)
	igrac.vrati_na_pocetak(pocetak)
	if zivoti <= 0:
		_zavrsi(false)
	obrada_pogotka = false

func _na_cilj() -> void:
	if not zavrseno and not obrada_pogotka:
		_zavrsi.call_deferred(true)

func _zavrsi(pobjeda: bool) -> void:
	if zavrseno:
		return
	zavrseno = true
	if pobjeda:
		Zvuk.pusti("pobjeda")
	else:
		Zvuk.pusti("poraz")
	pauza.hide()
	get_tree().paused = true
	kraj.prikazi(pobjeda, bodovi)

func _nastavi() -> void:
	pauza.hide()
	get_tree().paused = false

func _glavni_izbornik() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/glavni_izbornik.tscn")

func _ponovno() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
