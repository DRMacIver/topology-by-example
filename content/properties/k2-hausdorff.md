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

In a [Hausdorff](t2.md) space two continuous maps agree on a closed set. A $k_2$-Hausdorff space keeps this conclusion for maps from compact Hausdorff spaces. It is implied by the [weak Hausdorff](../theorems/weak-hausdorff-implies-k2-hausdorff.md) property, and it implies [unique sequential limits](../theorems/k2-hausdorff-implies-unique-sequential-limits.md). For [$k_2$-spaces](k2-space.md) it is as strong as the weak Hausdorff property: a [$k_2$-Hausdorff $k_2$-space](../theorems/k2-space-k2-hausdorff-implies-cgwh.md) is compactly generated weak Hausdorff.
