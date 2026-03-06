extends Node2D
var salud
var ataques = {"Lanzallmas":20 ,"Cuchillada":15,"Llamarada":25,"AtaqueAla":10}
signal datosIniciales(vida,nombre,ataque1,ataque2,ataque3,ataque4)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play("default")
	salud = 100
	datosIniciales.emit(salud,"Chorizard",ataques.keys()[0],ataques.keys()[1],ataques.keys()[2],ataques.keys()[3],)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func bajarSalud(daño):
	salud-=daño
	return salud

func getDaño(ataque):
	$AtaqueSonido.play()
	return ataques[ataque]

func morir():
	$AnimatedSprite2D.stop()
	$AtaqueSonido.play()
	var tween = create_tween()
	tween.tween_property($AnimatedSprite2D, "modulate", Color(1, 1, 1, 0), 2.0)
