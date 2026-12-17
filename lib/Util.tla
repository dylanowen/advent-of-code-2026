---- MODULE Util ----
EXTENDS Naturals

RECURSIVE Fold(_, _, _)
Fold(op(_, _), base, S) ==
  IF S = {} THEN base
  ELSE LET x == CHOOSE y \in S : TRUE
       IN  op(x, Fold(op, base, S \ {x}))

SumSet(S)     == Fold(LAMBDA a, b : a + b, 0, S)
ProductSet(S) == Fold(LAMBDA a, b : a * b, 1, S)
====
