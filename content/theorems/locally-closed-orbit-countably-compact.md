---
name: Countable compactness in limit point compact $T_D$ $d$-spaces with finitely many orbits
kind: implication
hypotheses: [t-d, d-space, finitely-many-orbits, limit-point-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.LocallyClosedOrbits.countablyCompact
---
## Statement

Every [limit point compact](../properties/limit-point-compact.md)
[$T_D$](../properties/t-d.md) [$d$-space](../properties/d-space.md)
with [finitely many orbits](../properties/finitely-many-orbits.md)
is [countably compact](../properties/countably-compact.md).

## Proof

Suppose a countable open cover $(U_n)$ has no finite subcover.
For each $n$ choose a [closed specialisation](locally-closed-orbit-closed-point.md)
$p_n$ of a point outside $\bigcup_{i\le n}U_i$. This union misses
$p_n$ as well, since its complement is closed.

Each $U_i$ contains only finitely many terms, so the range of
$(p_n)$ is infinite. For any $x$, choose $U_i$ containing $x$ and
delete the finitely many points of the range in $U_i$ other than
$x$. They are closed points, so this leaves a neighbourhood of $x$.
Thus the range has no accumulation point, a contradiction. $\blacksquare$
