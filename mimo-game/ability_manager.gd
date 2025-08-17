extends Node

# Um dicionário que mapeia nomes de habilidades aos seus arquivos de cena.
# Adicionaremos a habilidade de espada aqui quando ela for criada.
var ability_scenes = {
	"Sword": "res://sword_ability.tscn"
}

var current_ability_node = null

# Equipa uma nova habilidade
func equip_ability(ability_name: String):
	# Remove qualquer habilidade que já esteja equipada
	unequip_current_ability()

	if ability_scenes.has(ability_name):
		var ability_scene_path = ability_scenes[ability_name]
		var ability_scene = load(ability_scene_path)

		if ability_scene:
			current_ability_node = ability_scene.instantiate()
			# Adiciona a habilidade como um nó filho do Mimo (o dono deste nó)
			owner.add_child(current_ability_node)
			print("Habilidade '%s' equipada!" % ability_name)
		else:
			print("Falha ao carregar a cena da habilidade: %s" % ability_scene_path)
	else:
		print("Habilidade desconhecida: %s" % ability_name)

# Remove a habilidade atualmente equipada
func unequip_current_ability():
	if is_instance_valid(current_ability_node):
		current_ability_node.queue_free()
		current_ability_node = null
		print("Habilidade desequipada.")
