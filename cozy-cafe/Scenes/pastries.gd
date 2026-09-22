extends Area2D


func _on_body_entered(body):
	print("Pastry stand entered by:", body.name)

	if body.name == "Player":
		body.near_pastries = self
		print("Pastry stand linked")


func _on_body_exited(body):
	print("Pastry stand exited by:", body.name)

	if body.name == "Player":
		body.near_pastries = null
		print("Pastry stand unlinked")


func open_pastries_menu():

	var pastries_menu = get_tree().get_first_node_in_group("pastries_menu")

	if pastries_menu != null:
		pastries_menu.open()
	else:
		print("ERROR: Pastries menu not found")
