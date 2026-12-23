---
name: Locally orderable
role: secondary
cross_ids:
  pi-base: P000120
lean: TopologyByExample.LocallyOrderableSpace X
lean_invariant: TopologyByExample.Homeomorph.locallyOrderableSpace_iff
forms:
  adjective: locally orderable
  predicate: is locally orderable
  negation: is not locally orderable
  plural: are locally orderable
  plural_negation: are not locally orderable
---
## Definition

A space is **locally orderable** if every point has a [linearly orderable](linearly-orderable.md) neighbourhood in the subspace topology.

## Motivation

A locally orderable space has the topology of a linear order near each point, but not necessarily as a whole. The [circle](../spaces/circle/index.md) is locally orderable but not [linearly orderable](../theorems/linearly-orderable-implies-locally-orderable.md). Many consequences of an order are local and survive: the space is [radial](../theorems/locally-orderable-implies-radial.md) and [aspherical](../theorems/locally-orderable-implies-aspherical.md). Others do not: the [line with two origins](../spaces/line-two-origins/index.md) is locally orderable but not Hausdorff.
