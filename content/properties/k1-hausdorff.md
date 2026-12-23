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

Being $k_1$-Hausdorff restricts the [Hausdorff](t2.md) separation axiom to compact subspaces, asking only that every compact subset be Hausdorff in the subspace topology. It is a weakening of [$T_2$](t2.md) that sits alongside [KC](kc-space.md), [weak Hausdorff](weak-hausdorff.md), and [$k_2$-Hausdorff](k2-hausdorff.md) in the hierarchy of separation axioms used in convenient categories of topological spaces. In particular, it distinguishes spaces where compact subsets are well-behaved internally from spaces where compact subsets must also be closed.
