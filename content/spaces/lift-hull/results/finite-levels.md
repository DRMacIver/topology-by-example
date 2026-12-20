---
name: Compact sets meet each level finitely
order: 6
status: lean
lean: TopologyByExample.LiftHull.finite_levels
---
## Statement

For every compact set $K$ and every real $q$, the set
$\{x\in K:h(x)=q\}$ is finite.

## Proof

Suppose some levels meet $K$ infinitely, and let $t$ be the supremum
of these levels. Choose such levels $q_n$ tending to $t$, allowing
repetitions, and distinct $x_n\in K$ with $h(x_n)=q_n$. The set of
chosen points is a first-kind generator of level $t$ in $K$.
Consequently [uncountably many points of $K$ have height above $t$](above.md).
There are countably many heights and each level above $t$ meets
$K$ only finitely, a contradiction. $\blacksquare$
