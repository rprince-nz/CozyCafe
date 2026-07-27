extends Area2D

func _on_body_entered(body):
	print("Coffee Machine entered by:", body.name)

	if body.name == "Player":
		body.near_coffee_machine = self
		print("Coffee Machine linked")

func _on_body_exited(body):
	print("Coffee Machine exited by:", body.name)

	if body.name == "Player":
		body.near_coffee_machine = null
