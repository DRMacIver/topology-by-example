---
name: 'Weak Hausdorff'
aliases: []
role: secondary
cross_ids:
  pi-base: P000143
lean: TopologyByExample.WeakHausdorffSpace X
lean_invariant: TopologyByExample.Homeomorph.weakHausdorff_iff
forms:
  adjective: 'weak Hausdorff'
  predicate: 'is weak Hausdorff'
  negation: 'is not weak Hausdorff'
  plural: 'are weak Hausdorff'
  plural_negation: 'are not weak Hausdorff'
---
## Definition

A space $X$ is **weak Hausdorff** if every continuous map $f : K \to X$
from a [compact](compact.md) [Hausdorff](t2.md) space $K$ has closed
image in $X$.

## Motivation

In a weak Hausdorff space the continuous image of a compact Hausdorff space is closed. The condition is weaker than the [Hausdorff](t2.md) axiom and than the [KC](../theorems/kc-space-implies-weak-hausdorff.md) property, and it implies [T₁](../theorems/weak-hausdorff-implies-t1.md). It is designed to be used together with compact generation: a [weak Hausdorff $k_2$-space](../theorems/k2-space-weak-hausdorff-implies-cgwh.md) is a compactly generated weak Hausdorff space. The [cocountable topology on the reals](../spaces/cocountable-reals/index.md) is weak Hausdorff but not Hausdorff.
