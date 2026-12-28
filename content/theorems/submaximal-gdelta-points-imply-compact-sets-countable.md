---
name: Compact sets in submaximal spaces with $G_\delta$ points
kind: implication
hypotheses: [submaximal, gdelta-points]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.SubmaximalSpace.compactSets_of_gdeltaPoints
---
## Statement

In a [submaximal](../properties/submaximal.md) space with
[$G_\delta$ points](../properties/gdelta-points.md), every
[compact set is countable](../properties/compact-sets-countable.md).

## Proof

A compact set $K$ contains only
[finitely many nonisolated points of the space](submaximal-compact-nonisolated.md).
If there are none, $K$ is compact and discrete, hence finite.
Otherwise choose such a point $p\in K$ and write
$\{p\}=\bigcap_n U_n$ with each $U_n$ open. Each $K\setminus U_n$ is
compact and contains fewer nonisolated points, so by induction each
is countable. Their union is $K\setminus\{p\}$, giving countability of
$K$. $\blacksquare$
