extends Area2D
@onready var sprite = $AnimatedSprite2D

var speed = 10 
var velocity = Vector2.ZERO 
var life = 100
var is_alive = true 

# REINTRODUZINDO AS VARIÁVEIS DE LOOT
@export_category("Loot System")
@export var armas_para_dropar: Array[PackedScene]
@export var chance_de_drop: float = 0.5

func _physics_process(delta: float) -> void:
	if is_alive:
		move(delta)
	pass 
	
func move(delta):
	var player = get_tree().get_first_node_in_group("player")
	if not player: return 
	var direction = global_position.direction_to(player.global_position)
	var push = Vector2.ZERO 
	for enemy in get_tree().get_nodes_in_group("enemies"):
		if enemy != self:
			if global_position.distance_to(enemy.global_position) < 40:
				push += enemy.global_position.direction_to(global_position)
		
	var final_direction = (direction + push).normalized()
	
	velocity = velocity.lerp(final_direction * speed, 0.1)
	
	global_position += velocity * delta 
	if global_position.x < player.global_position.x:
		sprite.flip_h = false
	else:
		sprite.flip_h = true 
	pass

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("bullets"):
		area.queue_free()
		
		# Garante que a bala tem a propriedade damage antes de tirar vida
		if "damage" in area:
			life -= area.damage
		else:
			life -= 20 # Dano padrão caso não encontre na bala
			
		if has_node("AnimationPlayer"):
			$AnimationPlayer.play("hit")
			
		if life <= 0:
			die()
			
	if area.get_parent().is_in_group("player"):
		if area.get_parent().has_method("die"):
			area.get_parent().die()
		die()
		
	pass

func die():
	if not is_alive: return 
	is_alive = false 
	
	# SISTEMA DE LOOT COM OS NOMES EXATOS DA SUA FOTO
	if randf() <= chance_de_drop:
		var lista_armas = [
			"res://prefabs/pistol.tscn",
			"res://prefabs/machine_gun.tscn",
			"res://prefabs/rocket_launcher.tscn",
			"res://prefabs/shotgun.tscn",
			"res://prefabs/sniper.tscn"
		]
		
		var caminho_arma_sorteada = lista_armas[randi() % lista_armas.size()]
		var arma_resource = load(caminho_arma_sorteada)
		
		if arma_resource:
			var arma_instancia = arma_resource.instantiate()
			arma_instancia.global_position = global_position
			get_tree().current_scene.call_deferred("add_child", arma_instancia)

	if has_node("CollisionShape2D"):
		$CollisionShape2D.queue_free()
		
	sprite.play("death")
	await get_tree().create_timer(1.0).timeout
	queue_free()
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
