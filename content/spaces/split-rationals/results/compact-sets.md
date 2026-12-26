---
name: Compact sets near the origin
status: lean
lean: TopologyByExample.SplitRationals.compact_not_positive
order: 2
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md), no compact subset
of the rational space with split branches is positive. Thus for every
compact $K$ there are $a>0$ and finitely many branches containing between
them all points of $K$ of heights in $(0,a)$.

## Proof

The open rays $\{x:h(x)<n\}$, $n\in\mathbb N$, cover $K$, so its heights
are bounded. If $K$ were positive, the [choice of the branches](branch-system.md)
would give a branch $B$ detecting it. The branch is closed, since one
may delete its whole support from any ray. Thus $K\cap B=L_B$ would
be compact. But $L_B$ is infinite and discrete, as the deletion of $B$
may retain just one prescribed point of $L_B$. This is impossible.
$\blacksquare$
