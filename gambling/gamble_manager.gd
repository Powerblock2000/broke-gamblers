extends Node

signal money_changed(net_change : float)
signal goal_changed(goal_name : String, completion_condition_money : float)
signal goal_completed(goal_name : String)

const NUMBER_STR_REF : Dictionary = {1000000.0: "Mil", 1000000000.0 : "Bil", 1000000000000.0 : "Tri"}

var current_goal_condition : float
var current_goal_name : String
var current_bet : float = 0.0

var current_risk : int = 1
var money : float = 0:
	set(val):
		money_changed.emit(val - money)
		money = val
		print(money)
		if money >= current_goal_condition:
			_complete_goal()

var random : RandomNumberGenerator

func _ready() -> void:
	init_random()
	await get_tree().process_frame
	money = 20

func init_random(rand_seed : String = "") -> void:
	random = RandomNumberGenerator.new()
	if rand_seed != "":
		random.seed = rand_seed.hash()

func _complete_goal() -> void:
	goal_completed.emit(current_goal_name)

func set_goal(goal_name : String, completion_condition_money : float) -> void:
	goal_changed.emit(goal_name, completion_condition_money)

func get_number_string(number : float) -> String:
	var num_str : String = str(number)
	num_str = num_str.left(-2)
	
	if number < NUMBER_STR_REF.keys()[0]:
		pass
	elif number > NUMBER_STR_REF.keys()[0] and number < NUMBER_STR_REF.keys()[1]:
		num_str = "$%s %s" % [num_str.left(-6), NUMBER_STR_REF.values()[0]]
	elif number > NUMBER_STR_REF.keys()[1] and number < NUMBER_STR_REF.keys()[2]:
		num_str = "$%s %s" % [num_str.left(-9), NUMBER_STR_REF.values()[1]]
	else:
		num_str = "$%s %s" % [num_str.left(-12), NUMBER_STR_REF.values()[2]]
	
	return num_str

func init_gamble(odds : int, money_in : float) -> bool:
	var rand : int = random.randi_range(1, odds)
	var success : int = 1
	
	if rand != success:
		print("-%s" % money_in)
		money -= money_in
		return false
	else:
		print("+")
		money += money_in
		return true
