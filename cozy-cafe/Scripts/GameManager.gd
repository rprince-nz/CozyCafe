extends Node

var money = 0

# Everything the player has collected
var player_inventory = {}


func _ready():
	randomize()


func add_item(item_name: String, quantity: int = 1):
	if quantity <= 0:
		return

	if player_inventory.has(item_name):
		player_inventory[item_name] += quantity
	else:
		player_inventory[item_name] = quantity

	print("Added ", item_name, " x", quantity)
	print("Inventory:", player_inventory)


func remove_item(item_name: String, quantity: int = 1):
	if not player_inventory.has(item_name):
		return

	player_inventory[item_name] -= quantity

	if player_inventory[item_name] <= 0:
		player_inventory.erase(item_name)


func clear_inventory():
	player_inventory.clear()


func get_inventory():
	return player_inventory
