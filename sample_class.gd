extends Node
class_name SampleClass

@export var num1 := 123
@export var str1 := "some text"
@export var bool1 : = true
@export var arr1 := [10,11,12]
@export var dict1 := {
	"a": "b",
	"c": { "x": "y" }
}
@export var color1 := Color.ANTIQUE_WHITE

func save(file_name: String):
	var export_dict = {
		"num1" : num1,
		"str1": str1,
		"bool1": bool1,
		"arr1": arr1,
		"dict1": dict1,
		"color1": color1,
	}
	var save_file = FileAccess.open("user://" + file_name, FileAccess.WRITE)
	print("saving: " + save_file.get_path_absolute())
	if save_file == null:
		var error_str: String = error_string(FileAccess.get_open_error())
		push_warning("Couldn't open file because: %s" % error_str)
	var export_json = JSON.stringify(export_dict)
	print("export_json: " + export_json)
	save_file.store_string(export_json)
	
	

func load(file_name: String):
	var load_file = FileAccess.open("user://" + file_name, FileAccess.READ)
	print("loading: " + load_file.get_path_absolute())
	var json_text = load_file.get_as_text()
	var json = JSON.new()
	var error = json.parse(json_text)
	if error == OK:
		var data_received = json.data
		if typeof(data_received) == TYPE_DICTIONARY:
			print(data_received)
			num1 = data_received["num1"]
			str1 = data_received["str1"]
			bool1 = data_received["bool1"]
			arr1 = data_received["arr1"]
			dict1 = data_received["dict1"]
			color1 = data_received["color1"]
		else:
			print("Unexpected data")
	else:
		print("JSON Parse Error: ", json.get_error_message(), " in ", json_text, " at line ", json.get_error_line())
