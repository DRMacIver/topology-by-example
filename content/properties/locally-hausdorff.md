---
name: Locally Hausdorff
role: secondary
cross_ids:
  pi-base: P000084
lean: TopologyByExample.LocallyHausdorffSpace X
lean_invariant: TopologyByExample.Homeomorph.locallyHausdorffSpace_iff
forms:
  adjective: locally Hausdorff
  predicate: is locally Hausdorff
  negation: is not locally Hausdorff
  plural: are locally Hausdorff
  plural_negation: are not locally Hausdorff
---
## Definition

A space is **locally Hausdorff** if every point has a [Hausdorff](t2.md) neighbourhood in the subspace topology.

## Motivation

A locally Hausdorff space is Hausdorff near each point, although distinct points may fail to have disjoint neighbourhoods. This happens when [Hausdorff](../theorems/t2-implies-locally-hausdorff.md) spaces are glued along open sets, and the [line with two origins](../spaces/line-two-origins/index.md) is the simplest example. The property still implies [T₁](../theorems/locally-hausdorff-implies-t1.md) and [quasi-sobriety](../theorems/locally-hausdorff-implies-quasi-sober.md), so a locally Hausdorff space is [sober](sober.md). Every [strongly locally homogeneous](../theorems/strongly-locally-homogeneous-locally-hausdorff-implies-t2.md) locally Hausdorff space is Hausdorff.
