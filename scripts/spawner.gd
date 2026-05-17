extends Node2D

@export var cena_do_inimigo: PackedScene
@export var tempo_spawn: float = 3.0

func _ready():
	gerar_loop()

func gerar_loop():
	while true:
		await get_tree().create_timer(tempo_spawn).timeout
		
		if cena_do_inimigo != null:
			var inimigo = cena_do_inimigo.instantiate()
			
			if inimigo:
				# 1. Primeiro adiciona o inimigo no jogo
				get_tree().current_scene.add_child(inimigo)
				
				# 2. Faz ele nascer EXATAMENTE na mesma posição que você colocou o Spawner no mapa
				inimigo.global_position = global_position
