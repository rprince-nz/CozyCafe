extends CharacterBody2D

var speed = 200

var near_customer = null
var near_coffee_machine = null

var has_coffee = false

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

		# Collect coffee
		if near_coffee_machine != null and !has_coffee:
			has_coffee = true
			print("Coffee collected")

		# Give coffee to customer
		elif near_customer != null and has_coffee:
			has_coffee = false
			near_customer.interact()
