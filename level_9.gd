extends Node2D
var run = true
var c = Vector2i(1,22)
var f = Vector2i(22,1)
var move = 0
var k_1 = Vector2i(14,9)
var k_2 = Vector2i(21,10)
var k_3 = Vector2i(3,12)
var k_4 = Vector2i(10,12)
var k_5 = Vector2i(15,13)
var k_6 = Vector2i(18,16)
var k_7 = Vector2i(9,18)
var k_8 = Vector2i(13,19)
var k_9 = Vector2i(21,20)
var k_10 = Vector2i(16,21)
var o = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
func d(direction):
	if run:
		var l = c
		while $TileMapLayer.get_cell_source_id(c +direction) == 0:
				$TileMapLayer.set_cell(c,4,Vector2i(0,0))
				c += direction
				var t = create_tween()
				t.tween_property($NewPiskel26,"position",$TileMapLayer.map_to_local(c),0.15)
				await t.finished
				if k_1 == c:
					o += 1
					$NewPiskel30.hide()
				if k_2 == c:
					o += 1
					$NewPiskel31.hide()
				if k_3 == c:
					o += 1
					$NewPiskel27.hide()
				if k_4 == c:
					o += 1
					$NewPiskel28.hide()
				if k_5 == c:
					o += 1
					$NewPiskel29.hide()
				if k_6 == c:
					o += 1
					$NewPiskel32.hide()
				if k_7 == c:
					o += 1
					$NewPiskel36.hide()
				if k_8 == c:
					o += 1
					$NewPiskel35.hide()
				if k_9 == c:
					o += 1
					$NewPiskel33.hide()
				if k_10 == c:
					o += 1
					$NewPiskel34.hide()
				run = false
		if l != c:
			move += 1
	
	run = true
	if o == 10:
		if f == c:
			$CanvasLayer/Panel.show()

	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
	if Input.is_action_just_pressed("ui_right"):
		d(Vector2i.RIGHT)
	if Input.is_action_just_pressed("ui_left"):
		d(Vector2i.LEFT)
	if Input.is_action_just_pressed("ui_up"):
		d(Vector2i.UP)
	if Input.is_action_just_pressed("ui_down"):
		d(Vector2i.DOWN)
	$CanvasLayer/label.text = "MOVE %d" % move



func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()


func _on_button_2_pressed() -> void:
	get_tree().reload_current_scene()


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://level_10.tscn")


func _on_button_3_pressed() -> void:
	get_tree().change_scene_to_file("res://main.tscn")
