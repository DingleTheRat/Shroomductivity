extends Node

@onready var platform: AnimatableBody2D = %HeavenPlatform

const MAX_SCORE = 12

var score = 0

func add_point():
	score += 1
	if score == MAX_SCORE:
		platform.get_node("AnimationPlayer").play("move")
