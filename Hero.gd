extends Node2D
class_name Hero # class_name makes this class public

#@onready is make variable defined on start
#Defies this variable after node tree fully loaded.
# the sign "$" short version of get_node("AttackTimer")
@onready var attack_timer: Timer = $AttackTimer

# _ready function is triggers one time when script works. Like a constructor
func _ready() -> void:
	#equalize the timers work time to attack speed in game manager
	attack_timer.wait_time = GameManager.attack_speed
	
	#calling specified function when timer timeout
	attack_timer.timeout.connect(_on_attack_timer_timeout)
	
	#restarting timer
	attack_timer.start()
	
func _on_attack_timer_timeout() -> void:
	
	#gets Screne tree and gets every object inside of enemies group and returns them as an array
	var enemies_in_scene = get_tree().get_nodes_in_group("enemies")
	
	#if there is an enemy in the scene
	if enemies_in_scene.size() > 0:
		#select first enemy and trigger get damage function 
		var target_enemy = enemies_in_scene[0]
		
		if not target_enemy.is_queued_for_deletion():
			target_enemy.take_damage(GameManager.player_damage)
	#This triggers every time the timer timeouts
	#Later We use here for attacking enemie that stays front of array 
	# but for now we printing somethings on the console
	print("Pala Remzi is damaged: ", GameManager.player_damage)
	
	#later Here:
	#attacking animation for sprite2D
	#Sound effects 
	# TakeDamage function for enemies.
	
func _on_stats_changed(new_damage : int, new_speed : float) -> void:
	#updating speed directly without wait for timers timeout
	attack_timer.wait_time = new_speed
