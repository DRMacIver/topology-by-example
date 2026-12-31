---
name: 'Countably paracompact nodec $T_1$ spaces without isolated points have $\alpha_1$'
kind: implication
hypotheses: [t1, countably-paracompact, nodec, ~has-isolated-point]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.one_of_crowded_nodec
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[$T_1$](../properties/t1.md) [nodec](../properties/nodec.md) space
with [no isolated points](../properties/has-isolated-point.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Fix $x$ and let $C$ be the set of points that cannot be separated
from $x$ by disjoint neighbourhoods. Suppose $S$ converges to $x$.
Each $y\in S\setminus C$ has a neighbourhood disjoint from one of $x$,
so meeting $S$ in a finite set. Removing the other finitely many
points gives a neighbourhood isolating $y$ in $S\setminus C$.

Thus $S\setminus C$ is discrete and consists of nonisolated points
of the space. It is [closed](nodec-td-discrete-closed.md), since
$T_1$ implies $T_D$. Its complement is a neighbourhood of $x$,
so $S\setminus C$ is finite.

Given countably infinite $S_n$ converging to $x$, take the union of
their intersections with $C$. It contains almost all of each $S_n$,
and it converges to $x$ because
[$C$ itself does](nodec-neighbourhood-cluster-points-converge.md). $\blacksquare$
