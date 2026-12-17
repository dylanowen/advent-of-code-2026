---- MODULE DayXX ----
EXTENDS TLC, Util, Input, Naturals, Sequences

TypeOK ==

Init ==

Part1 == Len(Lines)

Part2 == 0

Done == PrintT(<<"part1", Part1>>) /\ PrintT(<<"part2", Part2>>)
====
