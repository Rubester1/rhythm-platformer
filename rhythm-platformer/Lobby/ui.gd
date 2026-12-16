extends Control

@onready var lobby = preload("res://Levels/lobby.tscn")
@onready var testlevel = preload("res://Levels/test_level.tscn")
@onready var tutorial = preload("res://Levels/tutorial.tscn")
@onready var ttutorial2 = preload("res://Levels/tutorial_2.tscn")
#@onready
@onready var stylewave = preload("res://Levels/stylewave.tscn")

@onready var menuButtons = $"Menu Buttons"
@onready var levelSelect = $"Level Select"
@onready var practiceTools = $"Menu Buttons/HBoxContainer/Practice Tools"
@onready var player = get_parent().get_parent()
@onready var hub = player.get_parent()
@onready var musicPlayer = hub.get_node("AudioStreamPlayer")

var ouroboros = preload("res://Music/Ouroboros.mp3")

signal practicetools

func showMenuButtons():
	menuButtons.visible = true

func _ready() -> void:
	menuButtons.visible = true
	levelSelect.visible = false

func _on_load_level_pressed() -> void:
	menuButtons.visible = false
	levelSelect.visible = true

func _on_close_levels_pressed() -> void:
	menuButtons.visible = true
	levelSelect.visible = false



func _on_testlevel_pressed() -> void:
	menuButtons.visible = false
	levelSelect.visible = false
	hub.loadlevel(ttutorial2)
	musicPlayer.stream = ouroboros
	musicPlayer.play()

func _on_tutorial_pressed() -> void:
	menuButtons.visible = false
	levelSelect.visible = false
	hub.loadlevel(ttutorial2)
	musicPlayer.stream = ouroboros
	musicPlayer.play()

func _on_ttutorial_2_pressed() -> void:
	menuButtons.visible = false
	levelSelect.visible = false
	#if practiceTools.button_pressed:
	#	practicetools.emit()
	hub.loadlevel(ttutorial2)

func _on_level_1_pressed() -> void:
	menuButtons.visible = false
	levelSelect.visible = false

func _on_level_2_pressed() -> void:
	menuButtons.visible = false
	levelSelect.visible = false
	#if practiceTools.button_pressed:
	#	practicetools.emit()
	hub.loadlevel(stylewave)



	
