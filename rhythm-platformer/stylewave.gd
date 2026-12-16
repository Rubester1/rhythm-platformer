extends Node2D

var barracuda = preload("res://Music/BarracudaNoisestorm.mp3")
@onready var audiostreamplayer = get_parent().get_node("AudioStreamPlayer")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	audiostreamplayer.stream = barracuda
	audiostreamplayer.play()#240 * (60.0 / 130.0))
	
	Rhythm.audiostreamplayer = audiostreamplayer
	Rhythm.bpm = 130
	Rhythm.notes_pace = "1/8"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
