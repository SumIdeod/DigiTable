extends Node
class_name ROLL

var dice_count: int
var dice_value: int
var dice_advantage: int

var result_table: PackedInt32Array


#function used to produce aDb notation quickly
func notate_self() -> String:
	return str(dice_count) + "D" + str(dice_value)

#WHY ISN'T THERE A FUCKIN' sum() FUNCTION IN THIS ENGINE!?!?!?!?
func sum(list: Array) -> int:
	var calculated_sum: int = 0
	for i in list.size(): calculated_sum += list[i]
	return calculated_sum

#Initiate dice to roll later
func setup_roll(count: int,value: int, advantage: int, do_report = null, report_message = null):
	dice_count = count
	dice_value = value
	dice_advantage = advantage
	#If do report is true print debug text in console, else skip
	if typeof(do_report) == TYPE_BOOL and do_report:
		if dice_advantage > 0: print("Initiated rolling " + notate_self() + " with " + str(dice_advantage) + "ADV")
		elif dice_advantage < 0: print("Initiated rolling " + notate_self() + " with " + str(dice_advantage) + "DIS")
		else: print("Initiated rolling " + notate_self() + " without ADV")
		#if a report is made and a report message is present add it in the next line
		if typeof(report_message) == TYPE_STRING:
			print("Note: " + report_message)

#roll the initiated dice
func commit_roll(do_report = null, report_message = null) -> void:
	result_table.clear()
	var roll_results: Array[int]
	#roll the dice
	for i in dice_count: 
		roll_results.append(randi_range(1,dice_value))
	#report
	if typeof(do_report) == TYPE_BOOL and do_report:
		print(notate_self() + " rolled " + str(roll_results))
		if typeof(report_message) == TYPE_STRING:
			print("Note: " + report_message)
	#add the rolls to the result table
	result_table.append_array(roll_results)

#roll the initiated dice with ADV / DIS
func commit_roll_Advantage(do_report = null, report_message = null) -> void:
	#create array for storing chosen roll
	var chosen_roll: PackedInt32Array 
	
	if typeof(do_report) == TYPE_BOOL and do_report and dice_advantage > 0:
		print("rolling " + notate_self() + " with " + str(dice_advantage) + "ADV")
	
	if typeof(do_report) == TYPE_BOOL and do_report and dice_advantage < 0:
		print("rolling " + notate_self() + " with " + str(abs(dice_advantage)) + "DIS")
	
	if dice_advantage > 0:
		for i in (dice_advantage + 1):
			commit_roll(do_report)
			if get_roll() > sum(chosen_roll):
				chosen_roll.clear()
				chosen_roll.append_array(get_roll_table())
	else:
		chosen_roll.append(9999)
		for i in (abs(dice_advantage) + 1):
			commit_roll(do_report)
			if get_roll() < sum(chosen_roll):
				chosen_roll.clear()
				chosen_roll.append_array(get_roll_table())
	
	#set the result table to the chosen roll
	result_table.clear()
	result_table.append_array(chosen_roll)
	#report final value
	if typeof(do_report) == TYPE_BOOL and do_report:
		print("rolled " + str(get_roll_table()))
		if typeof(report_message) == TYPE_STRING:
			print("Note: " + report_message)

#quickly roll uninitiated dice before getting their sum 
func quickroll_sum(count: int, value: int, advantage: int, discard = null) -> int:
	setup_roll(count,value,advantage)
	commit_roll_Advantage()
	#optional instant deletion of unused die
	if typeof(discard) == TYPE_BOOL and discard: queue_free()
	return get_roll()

#quickly roll uninitiated dice 
func quickroll_table(count: int, value: int, advantage: int, discard = null) -> PackedInt32Array:
	setup_roll(count,value,advantage)
	commit_roll_Advantage()
	#optional instant deletion of unused die
	if typeof(discard) == TYPE_BOOL and discard: queue_free()
	return get_roll_table()

#get the values of all rolled dice currently stored
func get_roll_table() -> PackedInt32Array:
	return result_table
	
#get the sum of all rolled dice currently stored
func get_roll() -> int:
	return sum(result_table) 
