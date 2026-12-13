extends Camera2D

func _ready():
	visible = true

@export var target : CharacterBody2D
func _process(delta):
	position = lerp(position, target.position + Vector2(target.velocity.x*0.5,target.velocity.y*0.25), 0.05)
