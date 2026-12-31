---
property: unique-sequential-limits
value: true
status: lean
lean: TopologyByExample.Alpha.PolarGap.unique
lean_proof: TopologyByExample.Alpha.PolarGap.unique G
---
Each point has a neighbourhood excluding any other specified point
since both [ideals](../index.md) contain the finite sets.
A sequence converging to an isolated point is eventually constant
and has no other limit. A sequence converging to both $p$ and $q$
would eventually lie in $\mathbb N$ and visit each natural number
only finitely often. Its range there would be infinite and
[belong to both $I$ and $J$](../results/polars.md).
Every member of $J$ meets every member of $I$ only finitely,
a contradiction. $\blacksquare$
