---- MODULE Day01 ----
EXTENDS TLC, Util, Input, Naturals, FiniteSets, Sequences

VARIABLES i, line_counts

\* All possible values from our input
Values == { Lines[k] : k \in DOMAIN Lines }

\* Our type check
TypeOK == /\ i \in 1..Len(Lines) + 1
          /\ line_counts \in [Values -> Nat]

Init == /\ i = 1
        /\ line_counts = [x \in Values |-> 0]

CountingDone == i = Len(Lines) + 1

Count == /\ ~CountingDone
         /\ line_counts' = [line_counts EXCEPT ![Lines[i]] = @ + 1]
         /\ i' = i + 1

\* Filter the set of all values stored in line_counts to a set where the Cardinality of the set
\* of values greater than the value is less than k
Top(k) == { x \in DOMAIN line_counts : Cardinality({ y \in DOMAIN line_counts : line_counts[y] > line_counts[x] }) < k }

Bottom(k) == { x \in DOMAIN line_counts : Cardinality({ y \in DOMAIN line_counts : line_counts[y] < line_counts[x] }) < k }

Part1 == ProductSet(Top(3))

Part2 == ProductSet(Bottom(3))

Done == CountingDone => PrintT(<<"part1", Part1>>) /\ PrintT(<<"part2", Part2>>)

====
