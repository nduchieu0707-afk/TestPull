extends Node2D
var plant_seed = preload("res://plant.tscn")

func _on_character_body_2d_tool_used(tool_name: String, use_position: Vector2) -> void:
	# Thêm vị trí nếu cần
	#var player_pos = $CharacterBody2D.global_position
	var grid_position = Vector2i(int(use_position.x / 16), int(use_position.y / 16))
	
	if tool_name == "Hoe":  # Kiểm tra tool name thay vì input
		var cell = $Layer/Grass.get_cell_tile_data(grid_position) as TileData
		if cell and cell.get_custom_data('useable'):
			$Layer/Soil.set_cells_terrain_connect([grid_position], 0, 0)
		print("Tool used: ", tool_name)

	elif tool_name == "Water":
		if $Layer/Soil.get_cell_tile_data(grid_position):
			$Layer/SoilWater.set_cell(grid_position, 0, Vector2i(randi_range(0, 2), 0)) # lấy ngẫu nhiên 3 ảnh soildwater
			print("water here")
	
	elif tool_name == "Plant":
		var soil_cell = $Layer/Soil.get_cell_tile_data(grid_position)
		if soil_cell:  # CHỈ CẦN CÓ ĐẤT LÀ TRỒNG ĐƯỢC
			var plant_position = Vector2(grid_position.x * 16 + 8, grid_position.y * 16 - 8)
			var plant = plant_seed.instantiate()
			add_child(plant)
			plant.position = plant_position
			print("Đã trồng cây tại: ", grid_position)
		
		
