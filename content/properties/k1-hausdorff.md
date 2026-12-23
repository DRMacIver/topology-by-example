---
name: '$k_1$-Hausdorff'
role: secondary
cross_ids:
  pi-base: P000170
lean: TopologyByExample.CompactTests.KOneHausdorff X
lean_invariant: TopologyByExample.CompactTests.k1h_iff
forms:
  adjective: '$k_1$-Hausdorff'
  predicate: 'is $k_1$-Hausdorff'
  negation: 'is not $k_1$-Hausdorff'
  plural: 'are $k_1$-Hausdorff'
  plural_negation: 'are not $k_1$-Hausdorff'
---
## Definition

A space is **$k_1$-Hausdorff** if every [compact](compact.md) subspace
is [Hausdorff](t2.md).

## Motivation

A space is $k_1$-Hausdorff if each of its compact subspaces is [Hausdorff](t2.md). This weakens the [Hausdorff](../theorems/t2-implies-k1-hausdorff.md) axiom, and is nevertheless strong enough to make compact sets closed: every $k_1$-Hausdorff space is a [KC space](../theorems/k1-hausdorff-implies-kc-space.md), and indeed the property is equivalent to having a [KC square](../theorems/k1-hausdorff-implies-kc-square.md). The [cocountable topology on the reals](../spaces/cocountable-reals/index.md) is $k_1$-Hausdorff but not Hausdorff. For [weakly locally compact](../theorems/weakly-locally-compact-k1-hausdorff-implies-t2.md) spaces the two are equivalent.
