---
name: Strongly KC
aliases: []
role: secondary
cross_ids:
  pi-base: P000103
lean: TopologyByExample.StronglyKCSpace X
lean_invariant: TopologyByExample.Homeomorph.stronglyKCSpace_iff
forms:
  adjective: strongly KC
  predicate: is strongly KC
  negation: is not strongly KC
  plural: are strongly KC
  plural_negation: are not strongly KC
---
## Definition

A space $X$ is **strongly KC** if every
[countably compact](countably-compact.md) subspace of $X$ is closed in $X$.

## Motivation

In a strongly KC space all [countably compact](countably-compact.md) sets are closed, and not just the compact ones as in a [KC space](../theorems/strongly-kc-implies-kc-space.md). Every [sequential Hausdorff](../theorems/t2-sequential-implies-strongly-kc.md) space has the property. It is unrelated to the [Hausdorff](t2.md) axiom in general: the [Tychonoff plank](../spaces/tychonoff-plank/index.md) is Hausdorff but not strongly KC, and the [cocountable topology on the reals](../spaces/cocountable-reals/index.md) is strongly KC but not Hausdorff.
