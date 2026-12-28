---
name: Compact sets in submaximal spaces with a small diagonal
kind: implication
hypotheses: [submaximal, small-diagonal]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.SubmaximalSpace.compactSets_of_smallDiagonal
---
## Statement

In a [submaximal](../properties/submaximal.md) space with a
[small diagonal](../properties/small-diagonal.md), every
[compact set is countable](../properties/compact-sets-countable.md).

## Proof

A compact set $K$ contains only
[finitely many nonisolated points of the space](submaximal-compact-nonisolated.md).
Induct on their number. When there are none, $K$ is discrete and
therefore finite.

Choose a nonisolated point $p\in K$. For every open neighbourhood
$U$ of $p$ the compact set $K\setminus U$ contains fewer such
points, so it is countable. Hence the family $(x)_{x\in K}$ converges
to $p$ [outside countably many exceptions](small-diagonal-cocountable-limits.md),
which makes its range $K$ countable. $\blacksquare$
