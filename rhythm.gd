extends Node

signal stepchange()#step: int)
signal stepscycled()

@export var bpm: float = 120.0
@export var notes_pace: String = "1/1"
# Full note = 1.0 or 1/1
# Half note = 0.5 or 1/2
# Quarter note = 0.25 or 1/4
# Eighth note = 0.125 or 1/8
var note_multiplier: float = 1
var wait_time
var thisstep = 0
var audiooffset = 0.6
var audiostreamplayer: AudioStreamPlayer = null
# = get_tree().get_root().get_node("Hub").get_node("AudioStreamPlayer")

var previous_total_steps: int = -1

func _ready() -> void:
	updatepace()

func updatepace():
	match notes_pace:
		"1/1": note_multiplier = 4
		"1/2": note_multiplier = 2
		"1/4": note_multiplier = 1
		"1/8": note_multiplier = 0.5
		"1/16": note_multiplier = 0.25
		_:
			print("Invalid notes pace, it must be either 1/1, 1/2, 1/4, 1/8, or 1/16, defaulting to 1/4...")
			note_multiplier = 1
	wait_time = ((60.0/bpm)*note_multiplier) # +0.75   # offset
	#print((60.0/bpm)*note_multiplier)

func _process(_delta: float) -> void:
	if audiostreamplayer != null:
		var song_time = audiostreamplayer.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency()
		var total_steps = int(floor(song_time / wait_time))
		
		if total_steps != previous_total_steps:
			previous_total_steps = total_steps
			
			thisstep = (total_steps % 8) + 1
			
			if thisstep == 1:
				stepscycled.emit()
			
			stepchange.emit()
