---
name: Coordinatewise convergence
order: 40
status: lean
lean: TopologyByExample.WeakHilbert.weak_lt_coordinateTopology
---
## Statement

On $H$ the topology of coordinatewise convergence is strictly coarser
than the weak topology.

## Proof

The coordinate projections are among the continuous linear functionals,
so their induced topology is coarser than the weak topology. It is
metrizable as the topology of a subspace of $\mathbb R^{\mathbb N}$.
Equality would make the weak topology metrizable, hence sequential,
contradicting the [union of finite-dimensional spheres](../sequential.md). $\blacksquare$
