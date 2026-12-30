---
name: 'Metrization via fully closed maps under open colouring'
kind: general
axioms: [oca]
concerns:
  properties: [compact, t2, locally-connected, countable-spread, second-countable, metrizable]
status: lean
lean: TopologyByExample.FullyClosedMaps.secondCountable
---
## Statement

Assume the [Open Coloring Axiom](../axioms/oca.md), or just its
restriction to subspaces of Baire space of size at most $\aleph_1$.
Let $X$ be a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md),
[locally connected](../properties/locally-connected.md) space of
[countable spread](../properties/countable-spread.md). If $X$
admits a continuous [fully closed map](oca-fully-closed-three-point-fibres.md)
with [metrizable](../properties/metrizable.md) fibres into a
[second countable](../properties/second-countable.md) Hausdorff
space, then $X$ is second countable and hence metrizable.

## Proof

The map is closed by compactness. By
[open colouring](oca-fully-closed-three-point-fibres.md),
only countably many fibres contain three or more points. Each
of these fibres is compact metrizable, so it has a countable basis.
The [component construction](fully-closed-component-network.md)
now gives $X$ a countable network. A compact Hausdorff space with
a countable network is
[second countable](compact-hausdorff-countable-network-second-countable.md).
$\blacksquare$
