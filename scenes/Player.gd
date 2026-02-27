extends CharacterBody2D

@onready var _sprite = $Sprite2D
@export var walk_speed = 200
@export var gravity = 200.0
@export var jump_speed = -300
var has_air_jumped = false
var double_tap_window = 0.3
var last_press = 0.0
var is_dashing = false
var is_crouching = false

func is_double_tap():
	var now = Time.get_ticks_msec() / 1000
	if (now - last_press <= double_tap_window):
		return true
	else:
		last_press = now
		return false
		

func _physics_process(delta):
	velocity.y += delta * gravity

	if (Input.is_action_pressed('ui_down')):
		_sprite.play('crouch')
		is_crouching = true 
	else:
		is_crouching = false
		_sprite.play('stand')

	if (is_on_floor() and 
		!is_crouching and
	   	Input.is_action_just_pressed('ui_up')):
		has_air_jumped = false
		velocity.y = +jump_speed
	
	if  (!has_air_jumped and 
		!is_on_floor() and 
		Input.is_action_just_pressed('ui_up')):
			velocity.y = jump_speed
			has_air_jumped = true
			print('double_jumped')
	
	if Input.is_action_just_pressed('ui_left'):
		if is_double_tap():
			is_dashing = true
			print('dashed')
	if Input.is_action_just_pressed('ui_right'):
		if is_double_tap():
			is_dashing = true
			print('dashed')
			
	if Input.is_action_pressed("ui_left"):
		if is_crouching:
			velocity.x = -0.5 * walk_speed
		elif is_dashing:
			velocity.x = -1.5 * walk_speed
		else:
			velocity.x = -walk_speed
		
	elif Input.is_action_pressed("ui_right"):
		if is_crouching:
			velocity.x = 0.5 * walk_speed
		elif is_dashing:
			velocity.x = 1.5 * walk_speed
		else:
			velocity.x = walk_speed
		
	else:
		is_dashing = false
		velocity.x = 0

	# "move_and_slide" already takes delta time into account.
	move_and_slide()
