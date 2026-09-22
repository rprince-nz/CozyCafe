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
		print("Coffee Machine unlinked")


func open_coffee_menu():

	var coffee_menu = get_tree().get_first_node_in_group("coffee_menu")

	if coffee_menu != null:
		coffee_menu.open()
	else:
		print("ERROR: Coffee menu not found")
