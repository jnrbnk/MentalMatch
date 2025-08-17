extends Node3D

# Esta função é chamada a cada frame. 'delta' é o tempo decorrido desde o frame anterior.
func _process(delta):
	# Verifica se a ação "attack" foi pressionada
	if Input.is_action_just_pressed("attack"):
		perform_attack()

func perform_attack():
	print("Ataque com espada executado!")
	# No futuro, aqui vamos tocar a animação de ataque.
