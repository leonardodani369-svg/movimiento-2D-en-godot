extends CharacterBody2D


@export var move_speed : float 
@export var jump_speed : float
@onready var animacion = $Animacion
var mirando_derecha = true
var atacando : bool = false

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")#gravedad que tiene por defecto godot

func _physics_process(delta):
	
	
	mover_en_x()
	direcciones()
	Jump(delta)
	ataca()
	animaciones()
	
	move_and_slide()
	
func animaciones():
	if !atacando: 
		#si esta atacando las demas animaciones se paudan hasta que esta termine
	
		if velocity.x:
			animacion.play("caminar")
		else:
				animacion.play("idle")
			
				if not is_on_floor():
						if velocity.y < 0:
							animacion.play("saltar")
						else:
							animacion.play("saltar")
						return
	
		
func mover_en_x():
	var input_axis = Input.get_axis("move_left","move_right")#detecta que tecla preciono
	velocity.x = input_axis * move_speed

	
func direcciones():
		#si el jugador mira a la derecha y apreta a la izquierda
		#si esta mirando a la izquierda y apreta derecha
	if( mirando_derecha and velocity.x < 0) or (not mirando_derecha and velocity.x > 0 ):
		scale.x *= -1
		mirando_derecha = not mirando_derecha
		
func Jump(delta):
	if Input.is_action_just_pressed("jump") and is_on_floor(): #controla que el jugador no salte infinitamente
		velocity.y = -jump_speed
	if not is_on_floor(): #funcion booleana que detecta si el ersonaje esta tocando el suelo.
		velocity.y += gravity * delta
		
func ataca():
	if Input.is_action_just_pressed("ataque"):
		atacando = true
		animacion.play("atacar")
	else:
		
		await(animacion.animation_finished)
		atacando = false
		
	
	

	
		
		


	
	
