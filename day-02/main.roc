import "day-02-input" as input : Str

waypoints : List(U8)
waypoints = ['r', 'o', 'y', 'g', 'b', 'v']

waypoints_inverted : Dict(U8, I64)
waypoints_inverted = Dict.empty()
	.insert('r', 0)
	.insert('o', 1)
	.insert('y', 2)
	.insert('g', 3)
	.insert('b', 4)
	.insert('v', 5)

waypoint_length = waypoints.len().to_i64_try().ok_or(0)

itPath : (I64, I64), U8 -> (I64, I64)
itPath = |(acc, currentWaypoint), item| {
	nextWaypoint = waypoints_inverted.get(item).ok_or(0)
	if currentWaypoint == nextWaypoint {
		return (acc + waypoint_length, nextWaypoint)
	}

	diff = (waypoint_length - currentWaypoint + nextWaypoint) % waypoint_length

	(acc + diff, nextWaypoint)
}

main! = |_| {
	lala = input.trim().iter_utf8()

	(pathLength, _) = lala.fold((0, 0), itPath)

	echo!("${Str.inspect(pathLength)}\n")

	instructionlist = List.from_iter(lala)

	r_count = instructionlist.count_if(|item| item == 'r')
	o_count = instructionlist.count_if(|item| item == 'o')
	y_count = instructionlist.count_if(|item| item == 'y')
	g_count = instructionlist.count_if(|item| item == 'g')
	b_count = instructionlist.count_if(|item| item == 'b')
	v_count = instructionlist.count_if(|item| item == 'v')


	appendFor : List(U8), U64, U8 -> List(U8)
	appendFor = |list, count, char| {
		if count == 0 {
			return list
		}
		appendFor(list.append(char), count-1, char)
	}

	fafa : List(U8)
	fafa = []
	sasa = appendFor(fafa, r_count, 'r')
	nana = appendFor(sasa, v_count, 'v')
	xaxa = appendFor(nana, b_count, 'b')
	rara = appendFor(xaxa, g_count, 'g')
	zaza = appendFor(rara, y_count, 'y')
	raza = appendFor(zaza, o_count, 'o')

	echo!("${Str.inspect(raza.fold((0, 0), itPath))}\n")

	Ok({})
}
