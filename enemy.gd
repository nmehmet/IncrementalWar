extends Node2D
class_name Enemy

#Enemy stats. Later we will update here from outside
@export var max_health: int = 50
var current_health: int
var gold_reward: int = 5

#We connect progress bar from node tree to script
@onready var health_bar: ProgressBar = $ProgressBar

func _ready() -> void:
	current_health = max_health
	health_bar.max_value = max_health
	health_bar.value = current_health
	
	#Using group systems 
	#this way player will search an object from enemy group to find an enemy to hit
	add_to_group("enemies")
	
func take_damage(amount: int) -> void:
	#Damage Calculations and update bar value
	current_health -= amount
	health_bar.value = current_health
	
	#check if enemyt died
	if current_health <= 0:
		die()
		return
	
	#using tween for hit effect
	var tween = create_tween()
	
	#making enemy red for 0.1 seconds an make white again 
	tween.tween_property(self, "modulate", Color.RED, 0.1)
	tween.tween_property(self, "modulate", Color.WHITE, 0.1)

func die() -> void:
	#delete the enemy from gorup this way hero will not attack it
	remove_from_group("enemies")
	#Change gold value from gamemachine and this triggers setter.
	GameManager.gold += gold_reward
	
	#we adding a animation using tween
	var tween = create_tween()
	
	#make animations play same time
	tween.set_parallel(true)
	tween.tween_property(self, "modulate", Color.RED, 0)
	tween.tween_property(self,"modulate:a", 0.0, 0.5)#a for alpha value to set opacity
	tween.tween_property(self,"scale", Vector2.ZERO, 0.5)#Making scale 0
	
	#Wait for animation finish
	await tween.finished
	
	#This is an operation for closing an object. Waits for other operations to end.
	#After that kills object
	queue_free()
	
	
