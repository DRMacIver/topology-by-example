---
name: "$\\Delta$-spaces with a generic point are finite"
kind: implication
hypotheses: [delta-set-space, has-generic-point]
conclusion: finite
status: lean
lean: TopologyByExample.DeltaSetSpace.finite
---
## Statement

Every [$\Delta$-space](../properties/delta-set-space.md) with a [generic point](../properties/has-generic-point.md)
is [finite](../properties/finite.md).

## Proof

The space is the [finite closure](delta-set-space-finite-closures.md)
of a singleton. $\blacksquare$
