extends CharacterBody3D

## A habilidade que este inimigo concede quando absorvido.
@export var ability_type: String = "None"

func _physics_process(delta):
	# Aplica a gravidade para que o inimigo caia no chão.
	if not is_on_floor():
		velocity.y -= 9.8 * delta

	move_and_slide()
