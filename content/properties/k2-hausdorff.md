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
