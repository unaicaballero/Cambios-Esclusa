extends CharacterBody2D

signal jugador_tocado(cuerpo: Node2D)

var direccion: float = 1.0

func _ready() -> void:
	# Los CharacterBody2D no tienen body_entered, así que creamos un Area2D
	# con la misma forma que detecta al jugador (capa 2).
	var zona := Area2D.new()
	zona.collision_layer = 0
	zona.collision_mask = 2
	zona.add_child($Forma.duplicate())
	add_child(zona)
	zona.body_entered.connect(jugador_tocado.emit)

func _physics_process(_delta: float) -> void:
	if position.y >= 406.0:
		direccion = -1.0
	elif position.y <= 174.0:
		direccion = 1.0
	velocity = Vector2(0, direccion * 350.0)
	move_and_slide()
