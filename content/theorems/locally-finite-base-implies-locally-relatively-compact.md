---
name: "Compact closures of least neighbourhoods"
kind: implication
hypotheses: [locally-finite-base]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.locallyRelativelyCompact
---
## Statement

Every space with a [locally finite base](../properties/locally-finite-base.md)
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The base is [point-finite](locally-finite-base-implies-point-finite-base.md),
so each point has a [least open neighbourhood](point-finite-base-implies-alexandrov.md).
The latter is compact, since a single member of any open cover contains
the point and thus covers the neighbourhood. Its
[closure is compact](locally-finite-base-compact-closures.md) as well. $\blacksquare$
