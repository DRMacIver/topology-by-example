---
name: "Alexandrov $\\Delta$-spaces have point-finite bases"
kind: implication
hypotheses: [alexandrov, delta-set-space]
conclusion: point-finite-base
status: lean
lean: TopologyByExample.DeltaSetSpace.pointFiniteBase
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) [$\Delta$-space](../properties/delta-set-space.md) has
a [point-finite base](../properties/point-finite-base.md).

## Proof

The [point closures are finite](delta-set-space-finite-closures.md),
so the [least open neighbourhoods](alexandrov-finite-closures-point-finite-base.md)
form a point-finite base. $\blacksquare$
