extends CanvasLayer
var dialog = ["Un pokemon salvaje ha aparecido", "El atacaque ha hecho "," de daño","No puedes huir de
tu destino", " ha sido derrotado", "El atacaque rival ha hecho "]
var text
var mostrandoTexto
var siguientePresionado
var finalizarJuego
signal ataqueSeleccionado(ataque)
signal termineLeer
signal rivalMuerto
signal jugadorMuerto

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$BarraJugador.flip_h = true
	$Combate.hide()
	$Ataque.hide()
	$Mochila.hide()
	$Pokemon.hide()
	$Correr.hide()
	$MenuAtaque.hide()
	mostrandoTexto=true
	siguientePresionado=false
	finalizarJuego=false
	mostrarDialogos(dialog[0])
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("siguiente"):
		if mostrandoTexto==false and finalizarJuego==false:
			$AceptarSonido.play()
			empezarCombate()
			termineLeer.emit()
		elif finalizarJuego==true: 
			$AceptarSonido.play()
			mostrarDialogos("Gracias por jugar!")
			
	if Input.is_action_just_pressed("atras"):
		mostrandoTexto=false
		volverMenuPrincipal()
		siguientePresionado=false

func crearDialogoMorir(auxiliar):
	mostrandoTexto=true
	text=auxiliar+dialog[4]
	$Informacion.show()
	$Dialogos.show()
	$MenuAtaque.hide()
	mostrarDialogos(text)
	
func crearDialogoDaño(auxiliar,turno):
	mostrandoTexto=true
	if turno==0:
		text=dialog[1]+str(auxiliar)+dialog[2]
	else:
		text=dialog[5]+str(auxiliar)+dialog[2]
	$Informacion.show()
	$Dialogos.show()
	$MenuAtaque.hide()
	mostrarDialogos(text)
	

func mostrarDialogos(dialogo):
	$Dialogos.text=""
	for letra in dialogo:
		$Dialogos.text+=letra
		$TeleotipoSonido.play()
		await get_tree().create_timer(0.05).timeout
	mostrandoTexto=false
		
func empezarCombate():
	$Dialogos.text=""
	$Combate.show()
	$Ataque.show()
	$Mochila.show()
	$Pokemon.show()
	$Correr.show()
	$Informacion.hide()
	
func volverMenuPrincipal():
	$MenuAtaque.hide()
	empezarCombate()
	
func rivalAtacando():
	$Combate.hide()
	$Ataque.hide()
	$Mochila.hide()
	$Pokemon.hide()
	$Correr.hide()
	

func _on_ataque_pressed() -> void:
	$Combate.hide()
	$Ataque.hide()
	$Mochila.hide()
	$Pokemon.hide()
	$Correr.hide()
	mostrandoTexto=true
	$MenuAtaque.show()

func vidaJugadorUpdate(vida):
	$VidaJugador.text=str(vida)
	if vida <=0:
		jugadorMuerto.emit()
	
func vidaRivalUpdate(vida,nombre):
	$NombreRival.text=nombre
	$VidaRival.text=str(vida)
	if vida <=0:
		rivalMuerto.emit()
	
func datosJugadoriniciar(vida,nombre,ataque1,ataque2,ataque3,ataque4):
	$Nombrejugador.text=nombre
	$VidaJugador.text=str(vida)
	$MenuAtaque/Ataque1.text=ataque1
	$MenuAtaque/Ataque2.text=ataque2
	$MenuAtaque/Ataque3.text=ataque3
	$MenuAtaque/Ataque4.text=ataque4

func finDelJuego():
	finalizarJuego=true
	$FinalSonido.play()
	$Combate.hide()
	$Ataque.hide()
	$Mochila.hide()
	$Pokemon.hide()
	$Correr.hide()
	$Informacion.show()
	
func funcionNoProgramada():
	mostrandoTexto=true
	$Informacion.show()
	$Dialogos.show()
	$Combate.hide()
	$Ataque.hide()
	$Mochila.hide()
	$Pokemon.hide()
	$Correr.hide()
	mostrarDialogos("No disponible por el momento")

func _on_ataque_1_pressed() -> void:
	ataqueSeleccionado.emit($MenuAtaque/Ataque1.text)
	
func _on_ataque_2_pressed() -> void:
	ataqueSeleccionado.emit($MenuAtaque/Ataque2.text)
	
func _on_ataque_3_pressed() -> void:
	ataqueSeleccionado.emit($MenuAtaque/Ataque3.text)

func _on_ataque_4_pressed() -> void:
	ataqueSeleccionado.emit($MenuAtaque/Ataque4.text)


func _on_mochila_pressed() -> void:
	funcionNoProgramada()

func _on_pokemon_pressed() -> void:
	funcionNoProgramada()


func _on_correr_pressed() -> void:
	mostrandoTexto=true
	$Informacion.show()
	$Dialogos.show()
	$Combate.hide()
	$Ataque.hide()
	$Mochila.hide()
	$Pokemon.hide()
	$Correr.hide()
	mostrarDialogos(dialog[3])
