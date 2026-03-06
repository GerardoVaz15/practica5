extends Node2D
var nombreRival
var vidaRival
var vidaJugador
var tuTurno=true
var danoAtaque

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func turnoRival():
	$HUD.rivalAtacando()
	danoAtaque=$Rival.atacar()
	vidaJugador=$Jugador.bajarSalud(danoAtaque)
	$HUD.vidaJugadorUpdate(vidaJugador)
	$HUD.crearDialogoDaño(danoAtaque,1)
	tuTurno = true
	
func endGame(): 
	$Musica.stop()
	$HUD.finDelJuego()
	

func _on_rival_datos_iniciales_r(vida: Variant, nombre: Variant) -> void:
	$HUD.vidaRivalUpdate(vida,nombre)
	nombreRival=nombre


func _on_jugador_datos_iniciales(vida: Variant, nombre: Variant, ataque1: Variant, ataque2: Variant, ataque3: Variant, ataque4: Variant) -> void:
	$HUD.datosJugadoriniciar(vida,nombre,ataque1,ataque2,ataque3,ataque4)


func _on_hud_ataque_seleccionado(ataque: Variant) -> void:
	danoAtaque=$Jugador.getDaño(ataque)
	vidaRival=$Rival.bajarSalud(danoAtaque)
	if vidaRival<=0:
		$HUD.vidaRivalUpdate(0,nombreRival)
		$HUD.crearDialogoMorir(nombreRival)
		tuTurno=true
	else:
		$HUD.vidaRivalUpdate(vidaRival,nombreRival)
		$HUD.crearDialogoDaño(danoAtaque,0)
		
		tuTurno=false

func _on_hud_termine_leer() -> void:
	if tuTurno==false:
		turnoRival()

func _on_hud_rival_muerto() -> void:
	$Rival.morir()
	endGame()

func _on_hud_jugador_muerto() -> void:
	$Jugador.morir()
	endGame()
