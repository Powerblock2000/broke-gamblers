extends Node

signal money_changed(net_change : float)

const NUMBER_STR_REF : Dictionary = {1000000.0: "Mil", 1000000000.0 : "Bil", 1000000000000.0 : "Tri"}

var money : float = 0.0:
	set(val):
		money_changed.emit(val - money)
		money = val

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

func init_gamble(odds : int, money_in : float) -> void:
	var rand : int = randi_range(1, odds)
	var success : int = 1
	
	print("rand : %s, success : %s" % [rand, success])
	
	if rand != success:
		money -= money_in
	else:
		money += money_in
