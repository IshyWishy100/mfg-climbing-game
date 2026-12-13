extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

const WALKSPEED = 100
const GRAVITY = 35
const JUMPPOWER = 4000
const MAXFALL = 5000

var coyotetimer = 0


func _physics_process(delta):
	
	var axis = Input.get_axis("left","right")
	velocity.x += axis * WALKSPEED * (0.3+(int(is_on_floor())*0.7))
	
	if velocity.x > 0:
		sprite.scale.x = -1
	elif velocity.x < 0:
		sprite.scale.x = 1
	
	velocity.y += GRAVITY
	if velocity.y > MAXFALL: velocity.y = MAXFALL
	if is_on_wall():
		if velocity.y >= 0:
			velocity.y *= 0.89
		if !is_on_floor():
			if get_wall_normal().x > 0:
				sprite.scale.x = -1
				pass
			elif get_wall_normal().x < 0:
				sprite.scale.x = 1
				pass
	if is_on_floor():
		velocity.x = velocity.x * 0.79
		if Input.is_action_pressed("up") && coyotetimer < 0:
			velocity.y = -JUMPPOWER
			sprite.play("jump")
			coyotetimer = 0
		else:
			coyotetimer = 10
	else:
		if axis == 0:
			velocity.x = velocity.x * 0.98
		else:
			velocity.x = velocity.x * 0.927
		if coyotetimer > 0:
			coyotetimer -= 1
		elif coyotetimer < 0:
			coyotetimer += 1
	if Input.is_action_just_pressed("up"):
		if !is_on_wall():
			if coyotetimer > 0:
				sprite.play("jump")
				velocity.y = -JUMPPOWER
				coyotetimer = 0
			else:
				coyotetimer = -5
	if Input.is_action_pressed("up") && is_on_wall():
		if !(velocity.y <= -450):
			velocity.y -= 45
	
	move_and_slide()
	
	#animations here
	
	if is_on_floor():
		if axis == 0 || is_on_wall():
			sprite.play("idle")
			pass
		else:
			sprite.play("walk")
			pass
	else:
		if is_on_wall():
			#sprite.play("wall")
			pass
		else:
			if velocity.y > 0:
				#sprite.play("fall")
				pass
	
