import "day-01-input" as input : Str

main! = |_| {
	lala = input.split_on("\n").keep_oks(|item| I64.from_str(item))

	set = Set.from_list(lala)
		.map(|n| (n, lala.count_if(|m| m == n)))
		.to_list()
		.sort_with_reversed(|(_, m1), (_, m2)| U64.order_relative_to(m1, m2))
		.take_first(3)
		.map(|(n, _)| n)
		.fold(1, I64.times)

	echo!("${Str.inspect(set)}\n")

	net = Set.from_list(lala)
		.map(|n| (n, lala.count_if(|m| m == n)))
		.to_list()
		.sort_with_reversed(|(_, m1), (_, m2)| U64.order_relative_to(m1, m2))
		.take_last(3)
		.map(|(n, _)| n)
		.fold(1, I64.times)

	echo!("${Str.inspect(net)}\n")
	Ok({})
}
