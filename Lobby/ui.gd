extends Control

@onready var lobby = preload("res://Levels/lobby.tscn")
@onready var testlevel = preload("res://Levels/test_level.tscn")
@onready var tutorial = preload("res://Levels/tutorial.tscn")
@onready var ttutorial2 = preload("res://Levels/tutorial_2.tscn")
#@onready
@onready var stylewave = preload("res://Levels/stylewave.tscn")

@onready var menuButtons = $"Menu Buttons"
@onready var levelSelect = $"Level Select"
@onready var practiceToolsButton = $"Menu Buttons/HBoxContainer/Practice Tools"
@onready var practiceToolsSection = $"Practice Tools"
@onready var practiceToolsSettings = practiceToolsSection.get_node("CenterContainer/GridContainer")
@onready var player = get_node("../..")
@onready var hub = player.get_parent()
@onready var musicPlayer: AudioStreamPlayer = hub.get_node("AudioStreamPlayer")

var ouroboros = preload("res://Music/Ouroboros.mp3")

func showMenuButtons():
	menuButtons.visible = true

func reset():
	#print("received")
	practiceToolsSection.visible = false
	for child in practiceToolsSettings.get_children():
		if child is BaseButton:
			child.button_pressed = false
	

func _ready() -> void:
	menuButtons.visible = true
	levelSelect.visible = false
	practiceToolsSection.visible = false
	
	SignalBus.reset.connect(reset)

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
	if practiceToolsButton.button_pressed:
		practiceToolsSection.visible = true
	hub.loadlevel(ttutorial2)

func _on_level_1_pressed() -> void:
	menuButtons.visible = false
	levelSelect.visible = false

func _on_level_2_pressed() -> void:
	menuButtons.visible = false
	levelSelect.visible = false
	if practiceToolsButton.button_pressed:
		practiceToolsSection.visible = true
	hub.loadlevel(stylewave)

func _on_back_to_lobby_pressed() -> void:
	player.reset()

func _on_invincibility_toggled(toggled_on: bool) -> void:
	player.invincible = toggled_on

func _on_inf_jump_toggled(toggled_on: bool) -> void:
	player.inf_jump = toggled_on

func _on_pause_timelines_toggled(toggled_on: bool) -> void:
	hub.get_tree().paused = toggled_on

func _on_slow_time_toggled(toggled_on: bool) -> void:
	match toggled_on:
		true: Engine.time_scale = 0.5; musicPlayer.pitch_scale = 0.5
		false: Engine.time_scale = 1.0; musicPlayer.pitch_scale = 1.0
