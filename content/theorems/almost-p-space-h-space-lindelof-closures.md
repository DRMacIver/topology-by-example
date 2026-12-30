---
name: A totally path disconnected Hausdorff almost P-space with an H-space structure has a point that no Lindelöf subspace missing it accumulates at
kind: general
concerns: {properties: [almost-p-space, t2, lindelof, h-space, totally-path-disconnected]}
status: lean
lean: TopologyByExample.AlmostPSpace.exists_unit
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md)
[almost P-space](../properties/almost-p-space.md) which is
[totally path disconnected](../properties/totally-path-disconnected.md)
and admits an [H-space structure](../properties/h-space.md).
There is a point $e$ such that every
[Lindelöf](../properties/lindelof.md) subspace whose closure contains
$e$ already contains $e$.

## Proof

Take the unit $e$ of an H-space structure. Left and right
multiplication by $e$ are homotopic to the identity. Every path in
$X$ is constant, so evaluating either homotopy at any point shows
that both translations equal the identity. Apply the
[two-sided unit criterion](almost-p-space-lindelof-unit.md). $\blacksquare$
