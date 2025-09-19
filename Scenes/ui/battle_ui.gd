extends CanvasLayer
class_name BattleUI

@export var char_stats:CharacterStats:set=_set_char_stats

@onready var hand: Hand = $Hand as Hand
@onready var mnana_ui: ManaUI = $MnanaUI as ManaUI
@onready var end_turn_button: Button = %EndTurnButton

func _ready() -> void:
	Events.player_hand_draw.connect(_on_player_hand_draw)
	end_turn_button.pressed.connect(_on_end_turn_button_pressed)



func  _set_char_stats(value:CharacterStats)->void:
	char_stats=value
	mnana_ui.char_stats=char_stats
	hand.char_stats=char_stats

func _on_player_hand_draw()->void:
	end_turn_button.disabled=false
	
func _on_end_turn_button_pressed()->void:
	end_turn_button.disabled=true
	Events.player_turn_ended.emit()
