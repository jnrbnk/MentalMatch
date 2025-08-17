extends CharacterBody3D

# --- Variáveis de Movimento ---
@export var speed = 5.0
@export var jump_velocity = 4.5

# --- Variáveis de Flutuação ---
@export var float_gravity = -2.0 # Gravidade suave para flutuar
@export var float_duration = 1.5 # Duração máxima da flutuação em segundos
var float_time_left = 0.0
var is_floating = false

# Pega a gravidade padrão das configurações do projeto para garantir consistência
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

@onready var anim_player = $AnimationPlayer
@onready var absorption_area = $AbsorptionArea
@onready var ability_manager = $AbilityManager
@onready var pivot = $Pivot

var is_absorbing = false
var absorb_timer = 0.0
const ABSORB_DURATION = 0.5

func _ready():
	# Conecta o sinal da área de absorção a uma função
	absorption_area.body_entered.connect(_on_absorption_area_body_entered)

func _physics_process(delta):
	# Gerencia a ação de absorver
	if Input.is_action_just_pressed("absorb") and not is_absorbing:
		is_absorbing = true
		absorb_timer = ABSORB_DURATION
		absorption_area.monitoring = true

	if is_absorbing:
		absorb_timer -= delta
		if absorb_timer <= 0:
			is_absorbing = false
			absorption_area.monitoring = false

	# Adiciona a gravidade
	if not is_on_floor():
		var current_gravity = gravity
		# Verifica se a flutuação está ativa
		if is_floating and Input.is_action_pressed("jump") and float_time_left > 0:
			current_gravity = float_gravity
			float_time_left -= delta
		else:
			is_floating = false # Para de flutuar se o botão for solto

		velocity.y += current_gravity * delta
	else:
		# Reseta a flutuação quando está no chão
		is_floating = false
		float_time_left = float_duration

	# Gerencia o Pulo
	if Input.is_action_just_pressed("jump"):
		if is_on_floor():
			velocity.y = jump_velocity
		elif float_time_left > 0: # Permite iniciar a flutuação no ar
			is_floating = true

	# Pega a direção do input (esquerda/direita)
	var input_dir = Input.get_vector("left", "right", "up", "down")
	var direction = (transform.basis * Vector3(input_dir.x, 0, 0)).normalized()

	# Aplica o movimento e a direção do personagem
	if direction:
		velocity.x = direction.x * speed
		if direction.x != 0:
			pivot.scale.x = sign(direction.x)
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	# Trava o eixo Z
	velocity.z = 0

	move_and_slide()
	update_animation()

func update_animation():
	var anim_name = "idle"

	if is_absorbing:
		anim_name = "absorb"
	elif is_floating:
		anim_name = "float"
	elif not is_on_floor():
		anim_name = "jump"
	else:
		if velocity.x != 0:
			anim_name = "run"
		else:
			anim_name = "idle"

	if anim_player.current_animation != anim_name:
		anim_player.play(anim_name)

func _on_absorption_area_body_entered(body):
	# Verifica se o corpo que entrou é um inimigo que pode ser absorvido
	if body.is_in_group("absorbable"):
		# Pega o tipo de habilidade do inimigo e a equipa através do gerenciador
		if body.has_method("get") and body.get("ability_type"):
			var ability = body.get("ability_type")
			if ability != "None":
				ability_manager.equip_ability(ability)

		body.queue_free() # Remove o inimigo da cena
