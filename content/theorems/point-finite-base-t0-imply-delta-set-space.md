---
name: "Point-finite bases give the $\\Delta$ property in $T_0$ spaces"
kind: implication
hypotheses: [point-finite-base, t0]
conclusion: delta-set-space
status: lean
lean: TopologyByExample.HasPointFiniteBase.deltaSet
---
## Statement

Every [$T_0$](../properties/t0.md) space with a
[point-finite base](../properties/point-finite-base.md)
is a [$\Delta$-space](../properties/delta-set-space.md).

## Proof

The space is [Alexandrov](point-finite-base-implies-alexandrov.md)
and has [finite point closures](point-finite-base-finite-closures.md).
These conditions give the
[$\Delta$ property](alexandrov-finite-closures-delta-set-space.md). $\blacksquare$
