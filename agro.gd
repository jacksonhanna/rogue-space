extends Area2D

@export var agro_range: float
var active: bool

# Called when the node enters the scene tree for the first time.
func _ready():
	$CollisionShape2D.shape.radius = agro_range
	active = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func player_in_range() -> Node:
	for body in get_overlapping_bodies():
		if body.is_in_group("player"):
			return body
	return null
			
	
