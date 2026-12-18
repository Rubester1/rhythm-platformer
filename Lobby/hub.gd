extends Node2D

var lobby = preload("res://Levels/lobby.tscn")
#var testlevel = preload("res://Levels/test_level.tscn")
#var tutorial = preload("res://Levels/tutorial.tscn")
#var ttutorial2 = preload("res://Levels/tutorial_2.tscn")
#var level1
#var customlevel

var currentlevel

@onready var player = $"Player"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	currentlevel = lobby.instantiate()
	add_child(currentlevel)

func loadlevel(level):
	Rhythm.thisstep = 0
	currentlevel.queue_free()
	currentlevel = level.instantiate()
	add_child(currentlevel)
	player.global_position = Vector2(0,0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
