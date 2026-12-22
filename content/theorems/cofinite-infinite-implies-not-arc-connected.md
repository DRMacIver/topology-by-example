---
name: 'Infinite cofinite spaces are not arc connected'
kind: implication
hypotheses: [has-cofinite-topology, ~finite]
conclusion: ~arc-connected
status: lean
lean: TopologyByExample.HasCofiniteTopology.not_arcConnected
---
## Statement

An [infinite](../properties/finite.md) space with the [cofinite topology](../properties/has-cofinite-topology.md) is not [arc connected](../properties/arc-connected.md).

## Proof

In an infinite cofinite space [any two nonempty open sets meet](../families/cofinite-topology/results/open-sets-meet.md),
since the union of their complements is finite.
So an infinite cofinite space is not Hausdorff, and it is not homeomorphic to $[0, 1]$. The subspace topology on
a subset of a cofinite space is the cofinite topology. A finite subspace is not homeomorphic
to the infinite space $[0, 1]$ either. Hence no subspace of a cofinite space is homeomorphic to $[0, 1]$.

An infinite space has two distinct points, and in a cofinite space no arc joins them. $\blacksquare$
