extends Node2D

var activaciones: int = 0
var baterias: int = 0
var terminado: bool = false
var muerto: bool = false

func _ready() -> void:
	for bateria: Area2D in [$BateriaA, $BateriaB]:
		bateria.body_entered.connect(_recoger_bateria.bind(bateria))
		
	for dron: CharacterBody2D in [$Dron, $Dron2, $Dron3, $Dron4]:
		dron.jugador_tocado.connect(_on_dron_tocado)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("reiniciar"):
		get_tree().reload_current_scene()

func _on_sensor_body_entered(cuerpo: Node2D) -> void:
	if baterias < 2:
		$Estado.text = "Te faltan baterías. Recógelas y vuelve a entrar."
		return
	else :
		activaciones += 1
		$Puerta/Forma.set_deferred("disabled", true)
		$Puerta.hide()
		$Estado.text = "%s ha activado el sensor." % cuerpo.name
		_actualizar_marcador()
		


func _recoger_bateria(_cuerpo: Node2D, bateria: Area2D) -> void:
	bateria.queue_free()
	baterias += 1
	$Estado.text = "Batería recogida."
	_actualizar_marcador()

func _on_salida_body_entered(_cuerpo: Node2D) -> void:
	if terminado:
		return
	if baterias < 2:
		$Estado.text = "Te faltan baterías. Recógelas y vuelve a entrar."
		return
	terminado = true
	$Estado.text = "Entrega completada. Pulsa R para repetir."

func _actualizar_marcador() -> void:
	$Marcador.text = "Baterías %d/2     ·     Activaciones %d" % [baterias, activaciones]
	
	
func _on_dron_tocado(cuerpo: Node2D) -> void:
	if muerto or terminado:
		return
	muerto = true
	cuerpo.set_physics_process(false)
	$Jugador.hide()
	$Estado.text = "Un dron te ha destruido. Reiniciando..."
	await get_tree().create_timer(1.0).timeout
	get_tree().reload_current_scene()
