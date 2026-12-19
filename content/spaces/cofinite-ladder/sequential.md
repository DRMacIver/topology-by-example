---
value: true
status: lean
lean: TopologyByExample.CoveredLadder.sequential
---
Suppose $A$ contains every limit of every sequence in $A$.
If a sequence converges outside $A$, then it is eventually outside
$A$, since otherwise a subsequence in $A$ has the same limit.

Every ladder still converges to both its prescribed limits in the
[original topology](../stationary-limits/index.md) and in the coarsening.
Thus $A^c$ passes all the original tests for openness. If $A^c$ is
nonempty, the distinguished ladder converges to a point of $A^c$,
so lies eventually in $A^c$ as well. Hence $A^c$ is open.
$\blacksquare$
