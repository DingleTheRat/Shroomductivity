extends Node2D

const X_PER_DELTA = 40

@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var direction: int = 1
func _process(delta: float) -> void:
	if ray_cast_right.is_colliding(): 
		direction = -1
		animated_sprite_2d.flip_h = true 
	if ray_cast_left.is_colliding():
		direction = 1
		animated_sprite_2d.flip_h = false

	position.x += direction * X_PER_DELTA * delta


func _on_heaven_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
