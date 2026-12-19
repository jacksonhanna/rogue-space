extends Node

var parent: CharacterBody2D

@export var speed: int
@export var jump_velocity: int

# Called when the node enters the scene tree for the first time.
func _ready():
	parent = get_parent()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	# Add the gravity.
	if not parent.is_on_floor():
		parent.velocity += parent.get_gravity() * delta
		
	parent.velocity.x = move_toward(parent.velocity.x, 0, delta)

func move(direction):
	parent.velocity.x = direction * speed
	
func jump():
	parent.velocity.y = jump_velocity
