---
name: Doubled Hausdorff torsion non-compact-open space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.DoublePoint
  module: TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace
forms:
  subject: the doubled Hausdorff torsion non-compact-open space
---
## Definition

The disjoint union of two copies of the [Hausdorff torsion non-compact-open space](../t2-torsion-non-compact-open-space/index.md), realised as the product of a two-point discrete space with that space.

## Description

Swapping the two clopen copies produces a fixed-point-free involution, so the space fails the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md). It remains [Hausdorff](t2.md), its homeomorphism group is still [torsion](torsion-homeomorphism-group.md) (of exponent $720$), and composition still fails to be continuous in the [compact-open topology](compact-open-homeo-group.md).
