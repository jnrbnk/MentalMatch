extends Camera3D

# Exporta a variável para que possamos definir o alvo (Mimo) no editor
@export var target: Node3D
@export var offset = Vector3(0, 2, 8) # Distância da câmera para o jogador
@export var smoothness = 0.1 # Suavidade do movimento da câmera

func _physics_process(delta):
	if target:
		# Calcula a posição desejada da câmera
		var target_position = target.global_transform.origin + offset

		# Interpola suavemente a posição da câmera para a posição alvo
		global_transform.origin = global_transform.origin.lerp(target_position, smoothness)

		# Garante que a câmera esteja sempre olhando para o jogador
		look_at(target.global_transform.origin)
