extends StaticBody2D

var growth_stage: int = 0

func _ready():
	# Cây tự động lớn sau 2 giây
	await get_tree().create_timer(2.0).timeout
	growth_stage = 1
	$Sprite2D.frame = growth_stage
