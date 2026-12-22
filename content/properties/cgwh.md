---
name: 'CGWH'
aliases: []
role: secondary
cross_ids:
  pi-base: P000148
lean: CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X
lean_invariant: TopologyByExample.Homeomorph.cgwh_iff
forms:
  adjective: 'CGWH'
  predicate: 'is CGWH'
  negation: 'is not CGWH'
  plural: 'are CGWH'
  plural_negation: 'are not CGWH'
---
## Definition

A **CGWH** space is a [compactly generated](k2-space.md)
[weak Hausdorff](weak-hausdorff.md) space.

## Motivation

Compactly generated weak Hausdorff spaces form a convenient category for algebraic topology: the category is complete, cocomplete, and Cartesian closed, and every CW-complex belongs to it. Relaxing [Hausdorff](t2.md) to [weak Hausdorff](weak-hausdorff.md) ensures that quotients and colimits behave well while still keeping compact subspaces closed.
