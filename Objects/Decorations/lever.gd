extends StaticBody2D

@export var reusable: bool = true
var enabled: bool = false
var switchable: bool = false

signal onsignal()
signal offsignal()

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Action") and switchable:
		if enabled == false:
			onsignal.emit()
			$Handle.rotation = 45
		elif enabled == true:
			offsignal.emit()
			$Handle.rotation = -45
		if reusable == false:
			process_mode = Node.PROCESS_MODE_DISABLED


#
#func _on_area_2d_body_entered(body: Node2D) -> void:
	#switchable = true
#
#func _on_area_2d_body_exited(body: Node2D) -> void:
	#switchable = false
#

func _on_area_2d_area_entered(_area: Area2D) -> void:
	switchable = true


func _on_area_2d_area_exited(_area: Area2D) -> void:
	switchable = false
