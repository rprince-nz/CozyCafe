extends CharacterBody2D

var speed = 200

var near_customer = null
var near_coffee_machine = null
var near_pastries = null

@onready var held_item_icon = $HeldItemIcon


func _ready():
	held_item_icon.visible = false


func _physics_process(delta):

	var direction = Vector2.ZERO

	if Input.is_action_pressed("ui_right"):
		direction.x += 1

	if Input.is_action_pressed("ui_left"):
		direction.x -= 1

	if Input.is_action_pressed("ui_down"):
		direction.y += 1

	if Input.is_action_pressed("ui_up"):
		direction.y -= 1

	velocity = direction.normalized() * speed

	move_and_slide()


	if Input.is_action_just_pressed("interact"):

		# Coffee machine
		if near_coffee_machine != null:
			near_coffee_machine.open_coffee_menu()
			return

		# Pastry stand
		if near_pastries != null:
			near_pastries.open_pastries_menu()
			return

		# Customer
		if near_customer != null:
			near_customer.interact()
