---
name: 'Point-countable bases on small subspaces'
order: 15
status: lean
lean: TopologyByExample.LadderSystems.Data.smallCuts_iff_pointCountable
---
## Statement

For any infinite cardinal $\kappa$, all subspaces of $X$ of size
at most $\kappa$ have point-countable bases if and only if every
family of at most $\kappa$ ladders admits pairwise disjoint tails.

## Proof

*Sufficiency.* Given these disjoint tails, all such subspaces are
[metrizable](small-metric.md), hence have
[point-countable bases](subspaces.md).

*Necessity.* Each subspace with a point-countable basis is
[metrizable](subspaces.md). The [small-subspace criterion](small-metric.md)
now applies. $\blacksquare$
