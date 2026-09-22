extends Panel


var quantities = {
	"Espresso": 0,
	"Cappuccino": 0,
	"Latte": 0
}


@onready var espresso_quantity = $Espresso/Quantity
@onready var cappuccino_quantity = $Cappuccino/Quantity
@onready var latte_quantity = $Latte/Quantity


func _ready():
	add_to_group("coffee_menu")
	visible = false
	update_display()

	add_to_group("coffee_menu")
	visible = false
	update_display()

func open():
	visible = true
	update_display()

func close():
	visible = false


func update_display():
	espresso_quantity.text = str(quantities["Espresso"])
	cappuccino_quantity.text = str(quantities["Cappuccino"])
	latte_quantity.text = str(quantities["Latte"])


func _on_espresso_minus_pressed():
	if quantities["Espresso"] > 0:
		quantities["Espresso"] -= 1

	update_display()


func _on_espresso_plus_pressed():
	quantities["Espresso"] += 1
	update_display()


func _on_cappuccino_minus_pressed():
	if quantities["Cappuccino"] > 0:
		quantities["Cappuccino"] -= 1

	update_display()


func _on_cappuccino_plus_pressed():
	quantities["Cappuccino"] += 1
	update_display()


func _on_latte_minus_pressed():
	if quantities["Latte"] > 0:
		quantities["Latte"] -= 1

	update_display()


func _on_latte_plus_pressed():
	quantities["Latte"] += 1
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
	quantities["Espresso"] = 0
	quantities["Cappuccino"] = 0
	quantities["Latte"] = 0

	update_display()
