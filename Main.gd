extends Node

var mob_scene := preload("res://mob.tscn")
@export var spawn_delay := 0.3

var screen_size: Vector2

func _ready():
	randomize()
	$Player.connect("hit", Callable(self, "_on_player_hit"))
	call_deferred("spawn_loop")


func spawn_loop() -> void:
	await get_tree().create_timer(1.0).timeout

	while true:
		await get_tree().create_timer(1.0).timeout 
		spawn_mob()



func spawn_mob():
	var mob = mob_scene.instantiate()
	add_child(mob)

	var spawn = $MobPath/MobSpawnLocation
	spawn.progress_ratio = randf()

	mob.position = spawn.position

	var direction = spawn.rotation + PI / 2
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction

	var speed = randf_range(mob.min_speed, mob.max_speed)
	mob.linear_velocity = Vector2(speed, 0).rotated(direction)

func _on_player_hit():
	get_tree().call_group("mobs", "queue_free")
	$Player.queue_free()
	
	
	
	
