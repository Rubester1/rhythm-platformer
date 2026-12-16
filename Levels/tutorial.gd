extends Node2D

@onready var deathwall = $DeathWall
@onready var deathflood = $DeathFlood

func _ready() -> void:
	var tween = create_tween()
	tween.tween_property(
		deathwall,
		"position:x",
		2627.0,
		16.0
	)
	
	await tween.finished
	
	var tween2 = create_tween()
	tween2.tween_property(
		deathflood,
		"position:y",
		-3542,
		30.0
	)
