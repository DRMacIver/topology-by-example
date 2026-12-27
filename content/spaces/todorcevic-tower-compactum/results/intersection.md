---
name: Common elements of a support
status: lean
lean: TopologyByExample.TodorcevicPairs.Tower.Allowed.infinite_common
---
## Statement

For $S\in X$, infinitely many natural numbers belong to every $T_i$
with $i\in S$.

## Proof

This is immediate for the empty support. For a nonempty finite $S$,
the last tower member indexed by $S$ lies in all the others apart
from finitely many exceptions. If $S$ is infinite, fix $n$ and choose
$n+2$ distinct indices in $S$. Their traces are distinct for large
enough $k$. The defining condition supplies a common element at least
$n$, and $n$ was arbitrary. $\blacksquare$
