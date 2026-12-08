extends Node

class SaveData extends Resource:
	var section : String
	var key : String
	var data : Variant ## CANNOT be an object!
	
	func _init(_section : String, _key : String, _data : Variant) -> void:
		section = _section
		key = _key
		data = _data

func get_all_saves() -> int:
	var saves : int = 0
	
	var files_in_dir : PackedStringArray = DirAccess.get_files_at("user://")
	for f in files_in_dir:
		if f.ends_with(".save"):
			saves += 1
	
	return saves

func save_data(_save_data : Array[SaveData], save_id : int, json_full_precision : bool = false):
	var cfg : ConfigFile = ConfigFile.new()
	
	for s in _save_data:
		var new_data : Variant = s.data
		if s.data is Object:
			continue
		new_data = JSON.stringify(s.data, "", true, json_full_precision)
		
		cfg.set_value(s.section, s.key, new_data)
	
	cfg.save("user://save_%s.save" % save_id)

func load_data(save_id : int) -> ConfigFile:
	var cfg : ConfigFile = ConfigFile.new()
	
	if not FileAccess.file_exists("user://save_%s.save" % save_id):
		return null
	
	cfg.load("user://save_%s.save" % save_id)
	return cfg
