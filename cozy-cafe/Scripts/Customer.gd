extends Area2D

@onready var label = $Label

func _ready():
	label.text = "Coffee Please"

func _on_body_entered(body):
	if body.name == "Player":
		body.near_customer = self

func _on_body_exited(body):
	if body.name == "Player":
		body.near_customer = null

func interact():

	label.text = "Thanks!"

	GameManager.money += 5

	print("Money:", GameManager.money)

	await get_tree().create_timer(1.5).timeout

	queue_free()
