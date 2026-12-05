import Tool exposing [count, get_crash, parse_crash, str_to_list]

import "Input/Day2.txt" as input_raw : Str

tape_dict = Dict.from_list([
		("r", 0),
		("o", 1),
		("y", 2),
		("g", 3),
		("b", 4),
		("v", 5)
])
tape_len = parse_crash(tape_dict.len(), U64.to_i8_try)

Robot := {rob_pos: Str, rob_dist: U16}.{

	new = || Robot.{rob_pos: "r", rob_dist: 0}

	dist = |self, in_target| {
		if (in_target == self.rob_pos)
				tape_len
			else {
				tape_left = get_crash(tape_dict, self.rob_pos)
				tape_right = get_crash(tape_dict, in_target)
				if (tape_left < tape_right) tape_right - tape_left
				else (tape_len - (tape_left - tape_right))
		}
	}

	travel = |self, in_target| {
		rob_step = self.dist(in_target)
		rob_dist = self.rob_dist + parse_crash(rob_step, I8.to_u16_try)
		Robot.{rob_pos: in_target, rob_dist}
	}

}

Day2 := {}.{

	prepare = |in_raw| {
		str_to_list(in_raw)
	}

	part1 = |in_clean| {
		var $rob_handle = Robot.new()
		for temp_target in in_clean {
			$rob_handle = $rob_handle.travel(temp_target)
		}
		$rob_handle.rob_dist
	}

	part2 = |in_clean| {
		var $rob_handle = Robot.new()
		tape_counts = Set.from_list(in_clean).to_list().map(|temp_char| (temp_char, count(in_clean, temp_char)))
		var $tape_counts = Dict.from_list(tape_counts)
		while True {
			if ($tape_counts.len() <= 0) break
			(target_char, target_dist) = $tape_counts.keys().fold(("", 0), |temp_acc, temp_target| {
				dist_test = $rob_handle.dist(temp_target)
				if (dist_test > temp_acc.1) (temp_target, dist_test)
				else temp_acc
			})
			target_count = parse_crash(get_crash($tape_counts, target_char), U64.to_u16_try)
			dist_loops = (target_count - 1) * parse_crash(tape_len, I8.to_u16_try)
			dist_new = $rob_handle.rob_dist + (parse_crash(target_dist, I8.to_u16_try) + dist_loops)
			$rob_handle = Robot.{rob_pos: target_char, rob_dist: dist_new}
			$tape_counts = $tape_counts.remove(target_char)
		}
		$rob_handle.rob_dist
	}

	run = || {
		input_clean = prepare(input_raw)
		(part1(input_clean), part2(input_clean))
	}

}

expect Day2.part1(Day2.prepare("obbvb")) == 16
expect Day2.part1(Day2.prepare("roygbv")) == 11
expect Day2.part1(Day2.prepare("vbgyor")) == 30
expect Day2.part1(Day2.prepare("vvvvvv")) == 35

expect Day2.part2(Day2.prepare("rybryb")) == 32
expect Day2.part2(Day2.prepare("vrvbvg")) == 33
expect Day2.part2(Day2.prepare("groovyyoyo")) == 55
expect Day2.part2(Day2.prepare("roygbvroygbvroygbv")) == 103