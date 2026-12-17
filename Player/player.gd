extends CharacterBody2D

class_name Player

const SPEED = 900.0
const JUMP_VELOCITY = -1440.0
var gravity = Vector2(0, 980)
var doublegravity = Vector2(0, 1960)
var highgravity = Vector2(0, 3920)

@export var coyote_duration: float = 0.12
var coyote_timer: float = 0.0

var lobby = preload("res://Levels/lobby.tscn")
var testlevel = preload("res://Levels/test_level.tscn")
var tutorial = preload("res://Levels/tutorial.tscn")
@onready var ui = $"CanvasLayer/UI"
@onready var hub = get_parent()
@onready var musicPlayer = hub.get_node("AudioStreamPlayer")

var canjump: bool = false
var currentobject = null
var bouncewall: bool = false

var invincible: bool = false
var inf_jump: bool = false
var fly: bool = false

@warning_ignore("unused_parameter")

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if is_on_floor():
		coyote_timer = coyote_duration
	elif not is_on_floor():
		coyote_timer -= delta
		if is_on_wall_only() and velocity.y >= 0:
			velocity += gravity * delta
		else:
			velocity += highgravity * delta
		if is_on_ceiling():
			velocity.y += 500
		
		
	# Handle jump.
	if Input.is_action_pressed("Jump") and (coyote_timer > 0.0 or inf_jump):
		velocity.y = JUMP_VELOCITY
		coyote_timer = 0.0
	
	if Input.is_action_just_pressed("Duck") and not is_on_floor():
		velocity.y = 5000
	
	if Input.is_action_just_pressed("Action"):
		if canjump == true:
			velocity.y = JUMP_VELOCITY
			canjump = false
			currentobject.used()
			
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if global_position.y > 600:
		reset()
	
	move_and_slide()

func _on_death_hitbox_body_entered(_body: Node2D) -> void:
	if not invincible:
		reset()

func reset(winner: bool = false):
	get_tree().paused = false
	Engine.time_scale = 1.0
	invincible = false
	inf_jump = false
	fly = false
	
	SignalBus.reset.emit()
	print("broadcasted")
	print("reset")
	hub.loadlevel(lobby)
	ui.showMenuButtons()
	musicPlayer.stop()

func _on_object_hitbox_body_entered(body: Node2D) -> void:
	print("entered")
	print(body)
	print(body.name)
	if body.name.begins_with("JumpOrb"):
		currentobject = body
		print("canjump")
		canjump = true
	elif body.name.begins_with("Bounce"):
		currentobject = body
		print(currentobject)
		bouncewall = true

func bounce():
	if bouncewall == true:
		velocity.y = JUMP_VELOCITY * 1.25

func _on_object_hitbox_body_exited(_body: Node2D) -> void:
	print("exited")
	currentobject = null
	print("cantjump")
	canjump = false
	bouncewall = false


func _on_win_hitbox_body_entered(_body: Node2D) -> void:
	reset(true)
