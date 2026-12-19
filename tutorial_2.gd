extends Node2D

var _2k9 = preload("res://Music/2k9 battle jam.mp3")
@onready var audiostreamplayer = get_parent().get_node("AudioStreamPlayer")
@onready var death = $Death
var tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Rhythm.previous_total_steps = -1
	Rhythm.thisstep = 0
	
	Rhythm.bpm = 120
	Rhythm.notes_pace = "1/1"
	Rhythm.updatepace()
	Rhythm.audiostreamplayer = audiostreamplayer
	
	audiostreamplayer.stream = _2k9
	audiostreamplayer.play()
	
	#await _on_stepchange
	await get_tree().create_timer(1.0).timeout
	
	tween = create_tween()
	tween.tween_property(
		death,
		"position:y",
		-1900,
		14.5
	)
	
	await tween.finished
	tween.kill()
	
	
	await get_tree().create_timer(0.5).timeout
	
	tween = create_tween()
	tween.tween_property(
		death,
		"position:y",
		-3600.0,
		6
	)
	
	await get_tree().create_timer(3.5).timeout
	
	await Rhythm.stepscycled
	Rhythm.notes_pace = "1/4"
	Rhythm.updatepace()
	
	tween.kill()
	
	tween = create_tween()
	tween.tween_property(
		death,
		"position:y",
		-8030.0,
		18.5
	).set_ease(Tween.EASE_IN) # Does this even do anything to a linear lmao
	

func _on_lever_onsignal() -> void:
	var tween2 = create_tween()
	tween2.tween_property($Death6, "position:x", 7090, 0.5)
	


func _on_lever_2_onsignal() -> void:
	tween.kill()
	await get_tree().create_timer(0.01).timeout
	var tween3 = create_tween()
	tween3.tween_property($Death, "position:y", 0, 11)
	#print("moving lava down")
	await tween3.finished
	#print("done moving lava down")


func _on_lever_3_onsignal() -> void:
	var _falltween: Tweener = create_tween().tween_property($Death3, "position:y", -4000, 1.0).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
