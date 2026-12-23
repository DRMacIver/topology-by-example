---
name: KC
aliases: [compact sets are closed]
cross_ids:
  pi-base: P000100
lean: TopologyByExample.KCSpace X
lean_invariant: TopologyByExample.Homeomorph.kcSpace_iff
forms:
  adjective: KC
  predicate: is KC
  negation: is not KC
  plural: are KC
  plural_negation: are not KC
---
## Definition

A topological space $X$ is **KC** if every compact subset of $X$ is closed.

The condition lies strictly between [Hausdorff](t2.md) and
[unique sequential limits](unique-sequential-limits.md): every Hausdorff space is
KC, and every KC space has unique sequential limits.

## Motivation

In a [Hausdorff](../theorems/t2-implies-kc.md) space compact sets are closed. A KC space keeps this conclusion alone, and it is often all that an argument needs. The property lies between the Hausdorff axiom and [unique sequential limits](../theorems/kc-implies-unique-sequential-limits.md), and also implies the [weak Hausdorff](../theorems/kc-space-implies-weak-hausdorff.md) property. The [cocountable topology on the reals](../spaces/cocountable-reals/index.md) and the [one-point compactification of the rationals](../spaces/opc-rationals/index.md) are KC but not Hausdorff.
