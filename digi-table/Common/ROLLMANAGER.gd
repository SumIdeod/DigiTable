extends Node
class_name ROLL_MANAGER

var ready_rolls = {}

#load a die and prepare its values
func prepare_roll(ID: String,dice_rolled: int,dice_value: int, roll_advantage:int) -> void:
	var roll: ROLL = ROLL.new()
	roll.setup_roll(dice_rolled, dice_value, roll_advantage)
	ready_rolls.set(ID,roll)

func _Rsum(count: int,value: int,advantage: int) -> int:
	prepare_roll("0",count,value,advantage)
	ready_rolls.get("0").commit_roll_Advantage()
	return ready_rolls.get("0").get_roll()

func _Rtable(count: int,value: int,advantage: int) -> PackedInt32Array:
	prepare_roll("0",count,value,advantage)
	ready_rolls.get("0").commit_roll_Advantage()
	return ready_rolls.get("0").get_roll_table()

func manage(command: String):
	
func _ready() -> void:
	print(_Rsum(1,6,0) + _Rsum(1,6,1))
	print(_Rtable(3,20,0))
