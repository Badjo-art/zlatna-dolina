extends CharacterBody2D

signal skocio

const BRZINA = 290.0
const SILA_SKOKA = -600.0
const GRAVITACIJA = 1500.0

@onready var animacija: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += GRAVITACIJA * delta
	if Input.is_action_just_pressed("skok") and is_on_floor():
		velocity.y = SILA_SKOKA
		skocio.emit()
	var smjer := Input.get_axis("kretanje_lijevo", "kretanje_desno")
	velocity.x = smjer * BRZINA
	if smjer != 0:
		animacija.flip_h = smjer < 0
	move_and_slide()
	var stanje := "mirovanje"
	if not is_on_floor():
		stanje = "skok"
	elif smjer != 0:
		stanje = "trcanje"
	if animacija.animation != stanje:
		animacija.play(stanje)

func vrati_na_pocetak(pozicija: Vector2) -> void:
	global_position = pozicija
	velocity = Vector2.ZERO
	$Camera2D.reset_smoothing()
