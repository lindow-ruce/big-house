extends HBoxContainer
class_name  StatsUI

@onready var block: HBoxContainer = $Block
@onready var blocklabel: Label = %Blocklabel
@onready var health: HBoxContainer = $Health
@onready var healthlabel: Label = %Healthlabel

func update_stats(stats:Stats)->void:
	blocklabel.text=str(stats.block)
	healthlabel.text=str(stats.health)
	
	block.visible=stats.block>0
	health.visible=stats.health>0
	
