app [main!] {
    cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import cli.Monotonic

import Tool exposing [print!, stringy]

import Day1
import Day2
import Day3

clock! = |in_day!, in_count| {
	var $time_total = 0.0
	var $test_return = ""
	for _ in 0..<in_count {
		time_before = Monotonic.now!()
		$test_return = in_day!()
		$time_total = $time_total + (time_before.elapsed!().to_nanos() // 100).to_dec() / 10_000_000
	}
	($test_return, $time_total)
}

main! = |in_args| {
	advent_list = [
		|| stringy(Day1.run()),
		|| stringy(Day2.run()),
		|| stringy(Day3.run!())
	]
	trial_count = 10
	arg_list = in_args.map(|temp_arg| temp_arg.display())
	(test_count, specific) = match arg_list {
		[temp_day] => match U64.from_str(temp_day) {
			Ok(temp_num) => (Untimed, Only(temp_num)),
			Err(_) => (Timed(trial_count), All),
		},
		["t", temp_day] => match U64.from_str(temp_day) {
			Ok(temp_num) => (Timed(trial_count), Only(temp_num)),
			Err(_) => (Timed(trial_count), All),
		},
		_ => (Timed(trial_count), All),
	}
	var $time_total = 0.0
	var $day_num = 1
	match (test_count, specific) {
		(Timed(temp_count), All) => {
			for temp_day in advent_list {
				return_pair = clock!(temp_day, temp_count)
				print!("Day ${$day_num.to_str()}: ${return_pair.0}")
				print!("${temp_count.to_str()} trials of day ${$day_num.to_str()} averages: ${(return_pair.1 / temp_count.to_dec()).to_str()} seconds.")
				$time_total = $time_total + return_pair.1
				$day_num = $day_num + 1
			}
			print!("${temp_count.to_str()} trials of all averages: ${($time_total / temp_count.to_dec()).to_str()} seconds.")
		}
		(Timed(temp_count), Only(temp_num)) => {
			for temp_day in advent_list {
				if $day_num == temp_num {
					return_pair = clock!(temp_day, temp_count)
					print!("Day ${$day_num.to_str()}: ${return_pair.0}")
					print!("${temp_count.to_str()} trials of day ${$day_num.to_str()} averages: ${(return_pair.1 / temp_count.to_dec()).to_str()} seconds.")
				}
				$day_num = $day_num + 1
			}
		}
		(Untimed, All) => {
			for temp_day in advent_list {
				print!("Day ${$day_num.to_str()}: ${clock!(temp_day, 1).0}")
				$day_num = $day_num + 1
			}
		}
		(Untimed, Only(temp_num)) => {
			for temp_day in advent_list {
				if $day_num == temp_num {
					print!("Day ${$day_num.to_str()}: ${clock!(temp_day, 1).0}")
				}
				$day_num = $day_num + 1
			}
		}
	}
	Ok({})
}
