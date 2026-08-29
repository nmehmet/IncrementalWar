extends CanvasLayer

#taking ui elements
@onready var gold_label : Label = $MarginContainer/VBoxContainer/GoldLabel
@onready var upgrade_button : Button = $MarginContainer/VBoxContainer/UpgradeButton

var upgrade_cost : int = 10
var damage_bonus : int =  5

func _ready() -> void:
	#Signal sunscriptions
	GameManager.gold_changed.connect(on_gold_changed)
	GameManager.stats_changed.connect(on_stats_changed)
	
	#Writing texts and gold after booting and loading for first time 
	on_gold_changed(GameManager.gold)
	update_button_text()
	
	upgrade_button.pressed.connect(on_upgrade_button_pressed)
	
#works on gold changed signal triggered
func on_gold_changed(new_gold: int) -> void:
	gold_label.text = "Gold: " + str(new_gold)
	#Disabling upgrade button if gold is not enough
	upgrade_button.disabled = new_gold < upgrade_cost

#Triggered when attack speed/damage cahnges 
func on_stats_changed(new_damage: int, new_attack_speed: float) -> void:
	#after every upgrade multiplying cost with 1.5
	upgrade_cost = upgrade_cost * 1.5
	
	update_button_text()
	#control button should be disabled because of cost change
	on_gold_changed(GameManager.gold)
	
	
func update_button_text() -> void:
	#updating button text
	upgrade_button.text = "UPGRADE DAMAGE\n UPGRADE COST:" + str(upgrade_cost) + "CURRENT DAMAGE: " + str(GameManager.player_damage)
	
func on_upgrade_button_pressed() -> void:
	#We use game manager to upgrade attack damage
	GameManager.Upgrade_Damage(upgrade_cost,damage_bonus)
	
	
	
	
