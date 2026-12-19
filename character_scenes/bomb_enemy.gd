extends CharacterBody2D

@export var damage: int
var agro: Area2D
var movement: Node
var health: Node
var player: CharacterBody2D

func _ready():
	agro = find_child("Agro")
	health = find_child("Health")
	movement = find_child("Movement")

func _physics_process(delta):
	if player:
		pursue()
	else:
		player = $Agro.player_in_range()
	move_and_slide()
	
func pursue():
	var distance = abs(player.position.x - position.x)
	var direction = (player.position.x - position.x) / distance
	if distance > 10:
		movement.move(direction)
		if is_on_wall():
			movement.jump()
	else:
		explode()
		
func explode():
	$BlastBox.visible = true # for testing
	await get_tree().create_timer(0.25).timeout
	for body in $BlastRadius.get_overlapping_bodies():
		if body == player:
			player.health.damage(damage)
	queue_free()
		
		
		
		
		
		
