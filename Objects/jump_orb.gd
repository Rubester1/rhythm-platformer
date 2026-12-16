extends StaticBody2D

@export var waittime: float = 4.0
@export var indicationtime: float = 1.0
@export var usabletime: float = 1.0
@export var uses: int = 1

@onready var label = $"Label"
@onready var ring = $"TextureRect"

func _ready() -> void:
	#label.text = str(uses)
	$CollisionShape2D.disabled = true
	$MeshInstance2D.modulate.a = 0.5
	print("summoned")
	await get_tree().create_timer(waittime).timeout
	
	print("tweened")
	var tween = create_tween()
	tween.tween_property(
		ring,
		"scale",
		Vector2(0.1,0.1),
		indicationtime
	)
	await tween.finished
	ring.queue_free()
	print("tween ended")
	if uses > 0:
		$CollisionShape2D.disabled = false
		$MeshInstance2D.modulate.a = 1.0
	if uses > 0:
		await get_tree().create_timer(usabletime).timeout
	if uses > 0:
		$CollisionShape2D.disabled = true
		$MeshInstance2D.modulate.a = 0.15

func used():
	if uses > 0:
		uses -= 1
		if uses == 0:
			$CollisionShape2D.disabled = true
			$MeshInstance2D.modulate.a = 0.15
	else:
		$CollisionShape2D.disabled = true
		$MeshInstance2D.modulate.a = 0.15
	

func _process(_delta: float) -> void:
	label.text = str(uses)
