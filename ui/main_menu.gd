extends Control

func _ready() -> void:
	$Button.pressed.connect(load_game)

func load_game() -> void:
	Globals.main.button_click_sound.play()
	Globals.main.cheesy_music_fade.play("fade")
	Globals.skill_tree = Globals.skill_scene.instantiate()
	Globals.add_skill_tree()
	Globals.skill_points_label.visible = true
	queue_free()
