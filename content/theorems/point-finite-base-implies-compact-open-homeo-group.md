---
name: "Homeomorphisms of spaces with a point-finite base"
kind: implication
hypotheses: [point-finite-base]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.HasPointFiniteBase.compactOpen
---
## Statement

Every space with a [point-finite base](../properties/point-finite-base.md)
has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

If a homeomorphism moved a point strictly upwards in the specialisation
preorder, the iterates of the inverse at that point would give a strictly
decreasing sequence of [natural number ranks](point-finite-base-specialisation-rank.md).
Hence comparable points in a single orbit are indistinguishable.
The space is [Alexandrov](point-finite-base-implies-alexandrov.md),
so the [orbit criterion](alexandrov-comparable-orbits.md) applies. $\blacksquare$
