import "Input/DayX.txt" as input_raw : Str
import Tool exposing [debug!, debugl!, print!, printl!]

DayX := {}.{

	prepare = |in_raw| {
		(0, 0)
	}

	part1! = |in_clean| {
		0
	}

	part2! = |in_clean| {
		0
	}

	run! = || {
		input_clean = prepare(input_raw)
		(part1!(input_clean.0), part2!(input_clean.1))
	}

}

# expect DayX.part1(DayX.prepare("").0) == 0

# expect DayX.part2(DayX.prepare("").1) == 0