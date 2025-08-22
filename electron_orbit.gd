extends Node2D

@export var radius_x := 40      # 椭圆的水平半径
@export var radius_y := 5       # 椭圆的垂直半径
@export var speed := 4      # 转速（弧度/秒）
@export var tilt_angle := 30.0   # 轨道倾斜角度（单位：度）
@export var direction_x = 1;
@export var direction_y = 1;

var angle := 0.0
var time_accumulator := 0.0

func _process(delta):
	angle += speed * delta
	time_accumulator += delta
	#var tilt_angle = sin(time_accumulator * 2.0) * 10.0  # 在 -45° 到 +45° 之间摆动

	# 原始椭圆坐标
	var x = cos(angle) * radius_x
	var y = sin(angle) * radius_y

	# 将角度转换为弧度
	var tilt_rad = deg_to_rad(tilt_angle)

	# 旋转椭圆坐标以实现倾斜
	var rotated_x = x * cos(tilt_rad) - y * sin(tilt_rad)
	var rotated_y = x * sin(tilt_rad) + y * cos(tilt_rad)

	$Electron.position = Vector2(rotated_x * direction_x, rotated_y * direction_y)
	
	 # 判断是否在“前面”或“后面”
	if y > 0:
		$Electron/FrontParticles.emitting = true
		$Electron/BackParticles.emitting = false
	else:
		$Electron/FrontParticles.emitting = false
		$Electron/BackParticles.emitting = true
		$Electron/BackParticles.z_index = -1
		
