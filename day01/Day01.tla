---- MODULE Day01 ----
EXTENDS TLC, Util, Input, Naturals, FiniteSets, Sequences

VARIABLES i, line_counts

\* All possible values from our input
Values == { Lines[k] : k \in DOMAIN Lines }

\* Our type check
\* line_counts: (x: Values) -> Nat
TypeOK == /\ i \in 1..Len(Lines) + 1
          /\ line_counts \in [Values -> Nat]

\* Initialize the line_counts for all Values to 0
Init == /\ i = 1
        /\ line_counts = [x \in Values |-> 0]

CountingDone == i = Len(Lines) + 1

\* change line_counts to return it's previous value except when called with Lines[i], int that case
\* return the previous value (denoted by @) + 1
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
