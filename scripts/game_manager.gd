extends Node

@onready var platform_animation_player: AnimationPlayer = %HeavenPlatform/AnimationPlayer
@onready var coins: Node = %Coins

var score: int = 0
var total_coins: int

func _ready() -> void:
	total_coins = coins.get_child_count()

func add_point():
	score += 1

	if score == total_coins:
		platform_animation_player.play("move")
