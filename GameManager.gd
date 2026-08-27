#extends is a way to inhertance
#everything on gscript must be inherited. And Node can be thinkable as a base class
extends Node

#Signals are publishers. They send signals to spesified listeners.
signal gold_changed(new_amount)
signal stats_changed(new_damage, new_speed)

#Using setget(Setters) for catching changes on values and send requests using signals 
#defining gold variable as an int. With setter we control if its setted. 
#By this anytime seter is triggered goldcahnged signal is triggered.
var gold: int = 0:
	set(value):
		gold = value
		gold_changed.emit(gold) #emit is for triggering signal.
		
#current damage of player.
var player_damage: int = 10

#timer takes a wait time parameter and we use attack speed for this parameter
var attack_speed: float = 1.0

#Defying a function for upgrading attack damage.
# func [name of function]([variable name]:[variable type], [variable2 name]:[variable2 type].....) -> [returning type]:
func Upgrade_Damage(cost : int, bonus_damage : int) -> void:
	if gold >= cost:
		gold -= cost
		player_damage += bonus_damage
		#Triggering stats changed stats because damage changed
		stats_changed.emit(player_damage,attack_speed)
