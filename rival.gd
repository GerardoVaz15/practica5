extends Node2D
var salud
signal datosInicialesR(vida, nombre)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play("default")
	salud = 100
	datosInicialesR.emit(salud,"Charizard")
	$Rugido.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func bajarSalud(daño):
	salud-=daño
	return salud

func atacar():
	var ataque = randi_range(0,3)
	var daño 
	if ataque == 0:
		daño = 15
	elif  ataque == 1:
		daño = 20
	elif ataque == 2:
		daño = 10
	elif ataque == 3:
		daño = 25
	return daño
	
func morir():
	$AnimatedSprite2D.stop()
	$Rugido.play()
	var tween = create_tween()
	tween.tween_property($AnimatedSprite2D, "modulate", Color(1, 1, 1, 0), 2.0)
	
