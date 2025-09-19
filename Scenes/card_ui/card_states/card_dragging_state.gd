extends Card_State

const DRAG_MINIMUM_THRESHOLD:=0.5
var minmum_drag_time_elapsed:=false

func enter()->void:
	var ui_layer=get_tree().get_first_node_in_group("ui_layer")
	if ui_layer:
		card_ui.reparent(ui_layer)
	
	card_ui.panel.set("theme_override_styles/panel",card_ui.DRAG_STYLE)
	Events.card_drag_started.emit(card_ui)
	minmum_drag_time_elapsed=false
	var threshold_timer:=get_tree().create_timer(DRAG_MINIMUM_THRESHOLD,false)
	threshold_timer.timeout.connect(func ():minmum_drag_time_elapsed=true)
	
func on_input(event:InputEvent)->void:
	var single_targeted:=card_ui.card.is_single_targeted()
	var mouse_motion:=event is InputEventMouseMotion
	var cancel=event.is_action_pressed("right_mouse")
	var confirm=event.is_action_released("left_mouse") or event.is_action_pressed("left_mouse")
	
	
	if single_targeted and mouse_motion and card_ui.targets.size()>0:
		transition_requested.emit(self,Card_State.State.AIMING)
		return
		
	if mouse_motion:
		card_ui.global_position=card_ui.get_global_mouse_position()-card_ui.pivot_offset
		
	if cancel:
		transition_requested.emit(self,Card_State.State.BASE)
		
	elif  confirm :
		get_viewport().set_input_as_handled()
		transition_requested.emit(self,Card_State.State.RELEASED)
func exit()->void:
	Events.card_drag_ended.emit(card_ui)
