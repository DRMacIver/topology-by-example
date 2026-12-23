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

Compactly generated weak Hausdorff spaces are the usual setting for algebraic topology, because the constructions made there, such as products, quotients and mapping spaces, can be arranged to stay inside the class. A space is of this kind if it is a [$k_2$-space](../theorems/cgwh-implies-k2-space.md) and [weak Hausdorff](../theorems/cgwh-implies-weak-hausdorff.md). Every such space is a [KC space](../theorems/cgwh-implies-kc-space.md), so its compact subsets are closed, although it need not be [Hausdorff](t2.md): the [one-point compactification of the rationals](../spaces/opc-rationals/index.md) is an example. Every [CW-complex](cw-complex.md) belongs to the class.
