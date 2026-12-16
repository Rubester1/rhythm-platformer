extends StaticBody2D

@export var step: int = 1
var thisstep = 1
var colorbrightness: int = 255

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Rhythm.stepchange.connect(_on_stepchange)
	$CollisionShape2D.disabled = true
	
	match step:
		1: $MeshInstance2D.modulate = Color(1, 0, 0)
		2: $MeshInstance2D.modulate = Color(1, 0.5, 0)
		3: $MeshInstance2D.modulate = Color(1, 1, 0)
		4: $MeshInstance2D.modulate = Color(0, 1, 0)
		5: $MeshInstance2D.modulate = Color(0, 1, 1)
		6: $MeshInstance2D.modulate = Color(0, 0, 1)
		7: $MeshInstance2D.modulate = Color(0.5, 0, 1)
		8: $MeshInstance2D.modulate = Color(1, 0, 1)

func _on_stepchange() -> void:
	#print("step changed")
	if thisstep < 8:
		thisstep += 1
	else:
		thisstep = 1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if thisstep == step or thisstep - 1 == step or thisstep + 7 == step:
		$MeshInstance2D.modulate.a = 1.0
		$CollisionShape2D.disabled = false
	else:
		$MeshInstance2D.modulate.a = 0.09
		$CollisionShape2D.disabled = true
