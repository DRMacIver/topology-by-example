---
name: '$k_2$-Hausdorff'
role: secondary
cross_ids:
  pi-base: P000171
lean: TopologyByExample.CompactTests.KTwoHausdorff X
lean_invariant: TopologyByExample.CompactTests.k2h_iff
forms:
  adjective: '$k_2$-Hausdorff'
  predicate: 'is $k_2$-Hausdorff'
  negation: 'is not $k_2$-Hausdorff'
  plural: 'are $k_2$-Hausdorff'
  plural_negation: 'are not $k_2$-Hausdorff'
---
## Definition

A space $X$ is **$k_2$-Hausdorff** if, for every [compact](compact.md)
[Hausdorff](t2.md) space $K$ and all continuous maps $f,g:K\to X$, the
coincidence set $\{z\in K:f(z)=g(z)\}$ is closed in $K$.

## Motivation

The $k_2$-Hausdorff property is a weak separation axiom that requires continuous maps from any compact Hausdorff space to have closed coincidence sets, generalising the fact that the diagonal of a [Hausdorff](t2.md) space is closed. It lies between [$T_2$](t2.md) and [weak Hausdorff](weak-hausdorff.md) in the family of separation conditions used for compactly generated spaces, and it implies [$k_1$-Hausdorff](k1-hausdorff.md) on spaces where compact subsets are Hausdorff. Together with [$k_2$-spaces](k2-space.md), it helps formulate well-behaved categories of spaces without requiring full Hausdorffness.
