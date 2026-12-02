import cli.Monotonic
import cli.Stdout

Tool := {}.{

	count = |in_list, in_target| {
		in_list.count_if(|temp_value| temp_value == in_target)
	}

	debug! = |in_value| {
		_ = Stdout.line!("${Str.inspect(in_value)}")
	}

	debugl! = |in_list| {
  		_ = Stdout.line!(Str.join_with(in_list.map(|temp_value| Str.inspect(temp_value)), ", "))
	}

	get_crash = |in_dict, in_key| {
		match in_dict.get(in_key) {
			Ok(temp_value) => temp_value,
			Err(KeyNotFound) => crash("unreachable")
		}
	}

	parse_crash = |in_string, in_parse| {
		parse_result = in_parse(in_string)
		match parse_result {
			Ok(temp_num) => temp_num,
			Err(_) => crash("unreachable")
		}
	}

	print! = |in_string| {
		_ = Stdout.line!(in_string)
	}

	printl! = |in_list| {
		_ = Stdout.line!(Str.join_with(in_list.map(|temp_value| temp_value), ", "))

	}

	runtime! = |in_value| {
		_ = Monotonic.now!()
		in_value
	}

	stringy = |in_data| {
		Str.inspect(in_data)
	}

	str_to_list = |in_string| {
		in_string.to_utf8().map(|temp_byte| Str.from_utf8_lossy([temp_byte]))
	}

}