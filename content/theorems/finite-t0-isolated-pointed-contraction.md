---
name: A contraction fixing an isolated point in a finite T₀ space
kind: general
concerns: {properties: [finite, t0, contractible, pointed-contractions]}
status: lean
lean: TopologyByExample.FiniteT0.isolated_pointed_contraction
---
## Statement

A [contractible](../properties/contractible.md) [finite](../properties/finite.md)
[T₀ space](../properties/t0.md) admits a
[pointed contraction](../properties/pointed-contractions.md)
at some isolated point.

## Proof

Order the space by $x\le y$ if $x\in\overline{\{y\}}$. The isolated
points are the maximal elements. There is a
[pointed contraction at some point](finite-t0-contractible-pointed-contraction.md)
and hence a [dismantling](finite-t0-pointed-dismantling.md) onto it.

We show by induction that the dismantling can end at a maximal
element. This holds for a singleton. Otherwise remove the first
beat point $x$ and choose a dismantling of the remainder ending
at a maximal element $y$ of the remainder. If $y$ is still maximal
in the whole space we are done.

Otherwise $y<x$, so $x$ is maximal. Since $x$ is a beat point
its strict predecessors have a greatest member, necessarily $y$.
Replay the dismantling of the remainder while keeping $x$.
No greatest strict predecessor is disturbed. If a deleted point
$z$ had least strict successor $w$ and $z<x$, then $z<y$
since $z\ne y$. Hence $w\le y<x$, and $w$ remains the least strict
successor. All deletions are therefore valid. Now delete $y$
from the final pair, leaving the isolated point $x$.
$\blacksquare$
