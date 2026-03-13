extends Area2D
@onready var impact_player = $AudioStreamPlayer2D

func _on_body_entered(body):
	print("collision")	
	if !impact_player.playing:
		impact_player.play()
	else:
		body.queue_free()
