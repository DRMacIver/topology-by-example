---
name: Normal Hausdorff
aliases: []
role: secondary
cross_ids:
  pi-base: P000007
lean: NormalSpace X ∧ T2Space X
lean_invariant: TopologyByExample.PropertyCombinations.NormalHausdorff.invariant
forms:
  adjective: normal Hausdorff
  predicate: is normal Hausdorff
  negation: is not normal Hausdorff
  plural: are normal Hausdorff
  plural_negation: are not normal Hausdorff
---
## Definition

A space $X$ is **normal Hausdorff** if it is [normal](normal.md) and [Hausdorff](t2.md).

## Motivation

With the [Hausdorff](../theorems/normal-hausdorff-implies-t2.md) axiom, points are closed, so [normality](../theorems/normal-hausdorff-implies-normal.md) also separates points from closed sets. Every normal Hausdorff space is therefore [regular](regular.md) and [Tychonoff](tychonoff-space.md). Normality alone implies much less: the [Sierpiński space](../spaces/sierpinski-space/index.md) is normal but not Hausdorff, and not even [regular](regular.md). For normal spaces the Hausdorff axiom is equivalent to [T₁](t1.md).
