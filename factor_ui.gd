extends Control

@export var jump_time_to_peak_slider: HSlider
@export var jump_time_to_peak_spinbox: SpinBox

@export var jump_time_to_descent_slider: HSlider
@export var jump_time_to_descent_spinbox: SpinBox

@export var jump_height_spinbox: SpinBox
@export var jump_height_slider: HSlider

@export var player: CharacterBody2D
@export var reset_button: Button


func _ready() -> void:
	jump_time_to_peak_slider.share(jump_time_to_peak_spinbox)
	jump_time_to_descent_slider.share(jump_time_to_descent_spinbox)
	jump_height_slider.share(jump_height_spinbox)
	
	jump_height_slider.value = player.jump_height
	jump_time_to_descent_slider.value = player.jump_time_to_descent
	jump_time_to_peak_slider.value = player.jump_time_to_peak
	
	reset_button.pressed.connect(_reset_scene)
	jump_height_slider.value_changed.connect(_update_jump_height)
	jump_time_to_peak_slider.value_changed.connect(_update_jump_time_to_peak)
	jump_time_to_descent_slider.value_changed.connect(_update_jump_time_to_descent)

func _update_jump_height(jump_height_value) -> void:
	print(jump_height_value)
	player.jump_height = jump_height_value

func _update_jump_time_to_peak(jump_time_to_peak_value) -> void:
	player.jump_time_to_peak = jump_time_to_peak_value

func _update_jump_time_to_descent(jump_time_to_descent_value) -> void:
	player.jump_time_to_descent = jump_time_to_descent_value

func _reset_scene() -> void: 
	get_tree().reload_current_scene()
