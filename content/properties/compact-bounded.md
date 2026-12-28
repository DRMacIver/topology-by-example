---
name: Compact-bounded
role: secondary
counted: false
lean: (TopologyByExample.CompactBoundedSpace X)
lean_invariant: TopologyByExample.CompactBoundedSpace.invariant
forms:
  adjective: compact-bounded
  predicate: is compact-bounded
  negation: is not compact-bounded
  plural: are compact-bounded
  plural_negation: are not compact-bounded
---
## Definition

A space $X$ is **compact-bounded** if for every sequence $(U_n)$ of nonempty
open sets in $X$, some compact set $K\subseteq X$ meets every $U_n$.

## Motivation

This holds whenever $X$ has a dense compact subset
by [using it for every sequence](../theorems/dense-compact-implies-compact-bounded.md).
In spaces of countable $\pi$-weight one can
[recover a dense compact set](../theorems/compact-bounded-countable-pi-weight-dense-compact.md)
by applying the definition to a $\pi$-base.
[Arbitrary products](../theorems/compact-bounded-products.md)
preserve compact-boundedness.
