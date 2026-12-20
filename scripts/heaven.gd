extends Area2D

@onready var platform_animation_player: AnimationPlayer = $"../HeavenPlatform/AnimationPlayer"
@onready var camera_animation_player: AnimationPlayer = %Camera2D/AnimationPlayer


func _on_body_entered(body: Node2D) -> void:
	if body is not CharacterBody2D:
		return

	set_deferred("monitoring", false)
	platform_animation_player.pause()
	camera_animation_player.play("move")
