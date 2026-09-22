extends Area2D

@onready var label = $Label


var order = {}


var coffees = [
	"Espresso",
	"Cappuccino",
	"Latte"
]


var pastries = [
	"Cookie",
	"Brownie",
	"Cake",
	"Donut"
]


func _ready():

	generate_order()

	update_order_label()


func _on_body_entered(body):

	if body.name == "Player":
		body.near_customer = self


func _on_body_exited(body):

	if body.name == "Player":
		body.near_customer = null


func generate_order():

	order.clear()

	var number_of_items = randi_range(1, 4)

	var possible_items = coffees + pastries

	possible_items.shuffle()


	for i in range(number_of_items):

		var item = possible_items[i]

		var quantity = randi_range(1, 2)

		order[item] = quantity


	# Make sure the customer has BOTH coffee and a pastry
	if not has_coffee() or not has_pastry():

		var coffee = coffees.pick_random()
		var pastry = pastries.pick_random()

		order.clear()

		order[coffee] = randi_range(1, 2)
		order[pastry] = randi_range(1, 2)


	print("Customer order:", order)


func has_coffee():

	for item in order:

		if item in coffees:
			return true

	return false


func has_pastry():

	for item in order:

		if item in pastries:
			return true

	return false


func update_order_label():

	var order_text = "I'd like:\n"

	for item in order:

		order_text += item + " x" + str(order[item]) + "\n"

	label.text = order_text


func interact():

	if check_order():

		label.text = "Thanks!"

		var payment = calculate_payment()

		GameManager.money += payment

		print("Correct order!")
		print("Payment: $", payment)
		print("Money:", GameManager.money)

		GameManager.clear_inventory()

		await get_tree().create_timer(1.5).timeout

		queue_free()

	else:

		label.text = "That's not my order!"

		print("Wrong order!")
		print("Customer wants:", order)
		print("Player has:", GameManager.player_inventory)

		await get_tree().create_timer(1.0).timeout

		update_order_label()


func check_order():

	var player_inventory = GameManager.player_inventory


	# Check everything the customer wants
	for item in order:

		var wanted_quantity = order[item]

		if not player_inventory.has(item):
			return false

		if player_inventory[item] < wanted_quantity:
			return false


	# Check that player hasn't collected unwanted items
	for item in player_inventory:

		if not order.has(item):
			return false

		if player_inventory[item] > order[item]:
			return false


	return true


func calculate_payment():

	var total_items = 0

	for item in order:

		total_items += order[item]


	# $5 base + $2 for every additional item
	return 5 + ((total_items - 1) * 2)
