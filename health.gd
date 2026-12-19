extends Node

var parent: CharacterBody2D

@export var health: int
var max_health: int

# Called when the node enters the scene tree for the first time.
func _ready():
	parent = get_parent()
	max_health = health

func damage(damage):
	health -= damage
	print("damaged " + parent.name + " by " + str(damage))
	if health <= 0:
		parent.queue_free()

func regenerate(amount):
	if health + amount > max_health:
		health += max_health - health
	else:
		health += max_health
