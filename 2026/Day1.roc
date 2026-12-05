import Tool exposing [parse_crash]

import "Test/Day1.txt" as input_test : Str
import "Input/Day1.txt" as input_raw : Str

Day1 := {}.{

	prepare = |in_raw| {
		in_raw.split_on("\n")
			.map(|temp_num| parse_crash(temp_num, I32.from_str))
	}

	target_size = 3

	part1 = |in_clean, in_toggle| {
		var $count_dict = Dict.empty()
		alter_dict = |in_entry| match in_entry {
			Err(Missing) => Ok(1),
			Ok(temp_value) => Ok(temp_value + 1)
		}
		for temp_num in in_clean {
			$count_dict = $count_dict.update(temp_num, alter_dict)
		}
		sub_start = if !in_toggle 0 else $count_dict.len() - target_size
		$count_dict.to_list()
			.sort_by_reversed(|temp_item| temp_item.1)
			.sublist({start: sub_start, len: target_size})
			.fold(1, |temp_acc, temp_item| temp_acc * temp_item.0)
	}

	run = || {
		input_clean = prepare(input_raw)
		(part1(input_clean, False), part1(input_clean, True))
	}

}

input_clean = Day1.prepare(input_test)

expect Day1.part1(input_clean, False) == 186276

expect Day1.part1(input_clean, True) == 193050