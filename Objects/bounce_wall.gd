extends StaticBody2D

@export var direction: String = "Right"
@export var waittime: float = 4.0
@export var indicationtime: float = 1.0
@export var uses: int = 1

var hasplayer: bool = false

@onready var label = $"Label"
@onready var ring = $"TextureRect"
@onready var player = get_tree().get_root().get_node("Hub/Player")
@onready var musicPlayer: AudioStreamPlayer = player.get_node("../AudioStreamPlayer")

var songtime
signal start_working

func _ready() -> void:
	label.text = str(uses)
	$CollisionShape2D.disabled = true
	$MeshInstance2D.modulate.a = 0.5
	print("summoned")
	
	await start_working
	
	print("tweened")
	var tween = create_tween()
	tween.tween_property(
		ring,
		"scale",
		Vector2(0.0,0.0),
		indicationtime
	)
	await tween.finished
	ring.queue_free()
	print("tween ended")
	if uses > 0:
		$CollisionShape2D.disabled = false
		$MeshInstance2D.modulate.a = 1.0
	if uses > 0:
		if direction == "Right":
			var tweenright = create_tween()
			tweenright.tween_property(
				self,
				"position:x",
				position.x + 50,
				0.1
			)
			await tweenright.finished
			if hasplayer:
				player.bounce()
			var tweenrightback = create_tween()
			tweenrightback.tween_property(
				self,
				"position:x",
				position.x - 50,
				1.0
			)
			
		elif direction == "Left":
			var tweenright = create_tween()
			tweenright.tween_property(
				self,
				"position:x",
				position.x - 50,
				0.1
			)
			await tweenright.finished
			if hasplayer:
				player.bounce()
			var tweenrightback = create_tween()
			tweenrightback.tween_property(
				self,
				"position:x",
				position.x + 50,
				1.0
			)
		else:
			print("No valid direction detected! Make sure you have either Right or Left in the box, without quotation marks!")
	if uses > 0:
		$CollisionShape2D.disabled = true
		$MeshInstance2D.modulate.a = 0.15

#func used():
	#if uses > 0:
		#uses -= 1
		#if uses == 0:
			#$CollisionShape2D.disabled = true
			#$MeshInstance2D.modulate.a = 0.15
	#else:
		#$CollisionShape2D.disabled = true
		#$MeshInstance2D.modulate.a = 0.15
	#

func _process(_delta: float) -> void:
	label.text = str(uses)
	var stop: bool = false
	
	songtime = musicPlayer.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency()
	
	if songtime >= waittime and not stop:
		stop = true
		start_working.emit()

func _on_bounce_wall_body_entered(_body: Node2D) -> void:
	hasplayer = true
	print("does in fact have")
	print(hasplayer)

func _on_bounce_wall_body_exited(_body: Node2D) -> void:
	hasplayer = false
	print(hasplayer)
