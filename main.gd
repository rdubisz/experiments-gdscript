extends Node2D

@onready var label: Label = $GridContainer/Label
@export var labelAsNode: Node # GridContainer/Label assigned in Inspector

enum {
	UNNAMED_1,
	UNNAMED_2
}

enum NamedEnum {
	ONE = 1,
	TWO = 2,
	THREE = 3
}

const ZERO = 0

@export var health: int = 100
@export var namedEnum: NamedEnum = NamedEnum.ONE


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("--- Executing _ready ---")
	testSettingProperties()
	testFunctionParams()
	testRandoms()
	testArrays()
	testLoop()
	testDictionaries()
	testEnums()
	testDebugModeStuff()
	
func testSettingProperties():
	print("--- Executing testSettingProperties ---")
	print(label)
	var theMessage = "Health: "
	print(theMessage + str(health))
	label.text = theMessage + str(health)
	label.modulate = Color.GREEN_YELLOW
	print(label)
	print($GridContainer/Label.text)
	print(get_node("GridContainer/Label").text)
	print(labelAsNode.text)
	if labelAsNode is Node2D:
		print("Yes, I'm a Node2D")

func testFunctionParams():
	print("--- Executing testFunctionParams ---")
	var vec1 = Vector2(1,1)
	print("vec1: " + str(vec1))
	var vec2 = Vector2(2,2)
	print("vec2: " + str(vec2))
	var vec  = addVectors2d(vec1, vec2)
	print("vec: " + str(vec))
	print("vec1: " + str(vec1))

func testRandoms():
	print("--- Executing testRandoms ---")
	print("randf: " + str(randf() * 10))
	print("randf_range: " + str(randf_range(1, 10)))
	print("randi_range: " + str(randi_range(1, 10)))
	
func testArrays():
	print("--- Executing testArrays ---")
	var freeArray = ["abc", 10, 3.14]
	print("freeArray: " + str(freeArray))
	var typedArray: Array[String] = ["abc", "xyz", "qwerty"]
	print("typedArray: " + str(typedArray))
	print("typedArray[1]: " + str(typedArray[1]))
	typedArray[1] = "Updated element"
	print("typedArray after update: " + str(typedArray))
	typedArray.remove_at(1)
	print("typedArray after remove_at: " + str(typedArray))
	typedArray.append("wow")
	typedArray.insert(0, "bang")
	print("typedArray after append and insert: " + str(typedArray))

func testDictionaries():
	print("--- Executing testDictionaries ---")
	var someDict = {
		"a": 1,
		"b": "value",
		"c": 10.4,
		"d": {"z": 10, "x": 20}
	}
	print("someDict: " + str(someDict))
	for i in someDict:
		print("someDict[" + str(i) + "]: " + str(someDict[i]))
	
	print("someDict[d][z]: " + str(someDict["d"]["z"]))
	

func testLoop():
	print("--- Executing testLoop ---")
	var freeArray = ["abc", 10, 3.14]
	print("freeArray: " + str(freeArray))
	
	for i in freeArray:
		print("i: " + str(i))
		
	for i in 4:
		print("i: " + str(i))
		
	var currentVal := 0
	while currentVal < 10:
		var toBeAdded := randi_range(0, 5)
		if toBeAdded % 2 == 0:
			print("Not adding even number (" + str(toBeAdded) + ")")
			continue
		elif toBeAdded == 5:
			print("Too much to add at once (" + str(toBeAdded) + ")")
			break
		else:
			print("Adding odd number (" + str(toBeAdded) + ")")
			currentVal += toBeAdded
		
	print("Finished: currentVal: " + str(currentVal))
	
func testEnums():
	print("--- Executing testEnums ---")
	var someEnum = UNNAMED_1
	print("someEnum: " + str(someEnum))
	someEnum = NamedEnum.THREE
	print("someEnum: " + str(someEnum))
	someEnum = ZERO
	print("someEnum: " + str(someEnum))
	someEnum = UNNAMED_2
	print("someEnum: " + str(someEnum))
	
	match namedEnum:
		NamedEnum.ONE:
			print("Chosen one")
		NamedEnum.TWO:
			pass
		_:
			print("Everything else")

func testDebugModeStuff():
	print("--- Executing testDebugModeStuff ---")
	print("Current function: " + get_stack()[0]["function"])
	print("Current function: " + str(get_stack()[0]["line"]))
	print("Current src: " + get_stack()[0]["source"]) 
	print_debug("abc")
	print_stack()

func addVectors2d(in1: Vector2, in2: Vector2):
	in1.x += in2.x
	in1.x += in2.x
	return in1

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("my_action_1"):
		print("--- Executing _input::my_action_1::pressed ---")
		label.modulate = Color.RED
	if event.is_action_released("my_action_1"):
		print("--- Executing _input::my_action_1::released ---")
		label.modulate = Color.BLUE_VIOLET
		health -=1
		label.text = "Health: " + str(health)

func _process(delta: float) -> void:
# Called every frame. 'delta' is the elapsed time since the previous frame.
	pass
