extends Panel


var quantities = {
	"Cookie": 0,
	"Brownie": 0,
	"Cake": 0,
	"Donut": 0
}


@onready var cookie_quantity = $Cookie/Quantity
@onready var brownie_quantity = $Brownie/Quantity
@onready var cake_quantity = $Cake/Quantity
@onready var donut_quantity = $Donut/Quantity


func _ready():

	add_to_group("pastries_menu")

	visible = false

	update_display()


func open():

	visible = true

	update_display()


func close():

	visible = false


func update_display():

	cookie_quantity.text = str(quantities["Cookie"])
	brownie_quantity.text = str(quantities["Brownie"])
	cake_quantity.text = str(quantities["Cake"])
	donut_quantity.text = str(quantities["Donut"])


func _on_cookie_minus_pressed():

	if quantities["Cookie"] > 0:
		quantities["Cookie"] -= 1

	update_display()


func _on_cookie_plus_pressed():

	quantities["Cookie"] += 1

	update_display()


func _on_brownie_minus_pressed():

	if quantities["Brownie"] > 0:
		quantities["Brownie"] -= 1

	update_display()


func _on_brownie_plus_pressed():

	quantities["Brownie"] += 1

	update_display()


func _on_cake_minus_pressed():

	if quantities["Cake"] > 0:
		quantities["Cake"] -= 1

	update_display()


func _on_cake_plus_pressed():

	quantities["Cake"] += 1

	update_display()


func _on_donut_minus_pressed():

	if quantities["Donut"] > 0:
		quantities["Donut"] -= 1

	update_display()


func _on_donut_plus_pressed():

	quantities["Donut"] += 1

	update_display()


func _on_collect_button_pressed():

	for item in quantities:

		var amount = quantities[item]

		if amount > 0:
			GameManager.add_item(item, amount)

	reset_quantities()

	close()


func _on_cancel_button_pressed():

	reset_quantities()

	close()


func reset_quantities():

	quantities["Cookie"] = 0
	quantities["Brownie"] = 0
	quantities["Cake"] = 0
	quantities["Donut"] = 0

	update_display()
