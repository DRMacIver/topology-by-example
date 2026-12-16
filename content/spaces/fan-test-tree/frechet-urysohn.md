---
value: false
status: lean
lean: TopologyByExample.FanTests.Tree.not_frechetUrysohn
---
## Proof

Fix a [test at the centre](cardinality-at-most-2-to-c.md). Its feet
$a_n$ at an apex $a$ converge to $a$. Its feet $b_{nm}$ at $a_n$
converge to $a_n$, so $a$ lies in the closure of the $b_{nm}$.

A sequence of these points converging to $a$ must eventually leave
each row, since the row together with its limit is compact and misses
$a$. Its terms are thus contained in a set of feet obtained by retaining
only a finite initial segment of each row. Such a set is closed,
since it meets each fan in at most a singleton and each test in only
finitely many feet. This contradicts convergence to $a$. $\blacksquare$
