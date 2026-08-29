extends Node2D

#preload loads the scene on ram and defines it as a variable
#We load the scene to ram for mobile device performance 
const ENEMY_SCENE = preload("res://enemy.tscn")

#Defining Referances for Spawn Position and Enemy Container
@onready var spawn_position: Marker2D = $SpawnPosition
@onready var enemy_container: Node = $EnemyContainer

func _ready():
	#conneting timer to our script and make it trigger our timeout function on timeout
	$SpawnTimer.timeout.connect(on_spawn_timer_timeout)
	
func on_spawn_timer_timeout() -> void:
	#if there is an enemy on screed do not spawn an oter enemy
	if get_tree().get_nodes_in_group("enemies").size() > 0: return
	
	#Create our new enemy
	var new_enemy = ENEMY_SCENE.instantiate()
	#set enemies transform
	new_enemy.global_position = spawn_position.global_position
	#add our enemy to container as a child object 
	enemy_container.add_child(new_enemy)
	
	
	
