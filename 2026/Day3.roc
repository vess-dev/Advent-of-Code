import Tool exposing [debug!, debugl!, get_crash, pairs, print!, printl!, str_to_list]

import "Input/Day3.txt" as input_raw : Str
import "Test/Day3a.txt" as input_3a : Str
import "Test/Day3b.txt" as input_3b : Str
import "Test/Day3c.txt" as input_3c : Str
import "Test/Day3d.txt" as input_3d : Str
import "Test/Day3e.txt" as input_3e : Str
import "Test/Day3f.txt" as input_3f : Str
import "Test/Day3g.txt" as input_3g : Str
import "Test/Day3h.txt" as input_3h : Str
import "Test/Day3i.txt" as input_3i : Str
import "Test/Day3j.txt" as input_3j : Str
import "Test/Day3k.txt" as input_3k : Str
import "Test/Day3l.txt" as input_3l : Str
import "Test/Day3m.txt" as input_3m : Str
import "Test/Day3n.txt" as input_3n : Str
import "Test/Day3o.txt" as input_3o : Str
import "Test/Day3p.txt" as input_3p : Str
import "Test/Day3q.txt" as input_3q : Str

Grid(type_x, type_y, type_value) := {
	grid_map: Set((type_x, type_y)),
	grid_x: Dict(type_x, List((type_x, type_y))),
	grid_y: Dict(type_y, List((type_x, type_y)))}
.{

	empty = || Grid.{grid_map: Set.empty(), grid_x: Dict.empty(), grid_y: Dict.empty()}

	set = |self, in_key, in_value| {
		(pos_x, pos_y) = in_key
		alter_list = |in_entry| match in_entry {
			Ok(temp_list) => Ok(temp_list.append(in_key)),
			Err(Missing) => Ok([in_key]),
		}
		grid_map = self.grid_map.insert(in_key)
		grid_x = self.grid_x.update(pos_y, alter_list)
		grid_y = self.grid_y.update(pos_x, alter_list)
		Grid.{grid_map, grid_x, grid_y}
	}

}

Day3 := {}.{

	prepare = |in_raw| {
		var $grid_handle = Grid.empty()
		var $pos_y = 0
		for temp_line in in_raw.split_on("\n") {
			var $pos_x = 0
			for temp_char in str_to_list(temp_line) {
				if (temp_char == "#") {
					$grid_handle = $grid_handle.set(($pos_x, $pos_y), temp_char)
				}
				$pos_x = $pos_x + 1
			}
			$pos_y = $pos_y + 1
		}
		$grid_handle
	}

	part1 = |in_clean| {
		pair_list = in_clean.grid_x.values().keep_if(|temp_line| temp_line.len() >= 2).map(|temp_line| pairs(temp_line)).join()
		pair_list.count_if(|temp_pair| {
			((left_x, left_y), (right_x, _)) = temp_pair
			pos_dist = right_x - left_x
			pos_y = left_y + pos_dist
			in_clean.grid_map.contains((left_x, pos_y)) and in_clean.grid_map.contains((right_x, pos_y))
		})
	}

	part2 = |in_clean| {
		pair_list = pairs(in_clean.grid_map.to_list())
		pair_list.count_if(|temp_pair| {
			((left_x, left_y), (right_x, right_y)) = temp_pair
			if (left_x < right_x) {
				if (left_y <= right_y) {
					x_diff = right_x - left_x
					y_diff = right_y - left_y
					left_test = (left_x - y_diff, left_y + x_diff)
					right_test = (right_x - y_diff, right_y + x_diff)
					in_clean.grid_map.contains(left_test) and in_clean.grid_map.contains(right_test)
				} else False
			} else False
		})
	}

	run! = || {
		input_clean = prepare(input_raw)
		(part1(input_clean), part2(input_clean))
	}

}

expect Day3.part1(Day3.prepare(input_3a)) == 1
expect Day3.part1(Day3.prepare(input_3b)) == 1
expect Day3.part1(Day3.prepare(input_3c)) == 1
expect Day3.part1(Day3.prepare(input_3d)) == 1
expect Day3.part1(Day3.prepare(input_3e)) == 2
expect Day3.part1(Day3.prepare(input_3f)) == 2
expect Day3.part1(Day3.prepare(input_3g)) == 2
expect Day3.part1(Day3.prepare(input_3h)) == 2
expect Day3.part1(Day3.prepare(input_3i)) == 5
expect Day3.part1(Day3.prepare(input_3j)) == 30

expect Day3.part2(Day3.prepare(input_3a)) == 1
expect Day3.part2(Day3.prepare(input_3k)) == 1
expect Day3.part2(Day3.prepare(input_3l)) == 1
expect Day3.part2(Day3.prepare(input_3m)) == 1
expect Day3.part2(Day3.prepare(input_3n)) == 6
expect Day3.part2(Day3.prepare(input_3o)) == 6
expect Day3.part2(Day3.prepare(input_3p)) == 5
expect Day3.part2(Day3.prepare(input_3q)) == 196