extends CanvasLayer

@onready var srca = [
	$Sucelje/ZivotiPanel/Red/Srce1,
	$Sucelje/ZivotiPanel/Red/Srce2,
	$Sucelje/ZivotiPanel/Red/Srce3
]

func osvjezi(bodovi: int, zivoti: int) -> void:
	$Sucelje/BodoviPanel/Bodovi.text = "Bodovi: %d" % bodovi
	for i in range(srca.size()):
		srca[i].visible = i < zivoti
