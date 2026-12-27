---
name: Weakly compact-bounded
role: secondary
counted: false
lean: (TopologyByExample.WeaklyCompactBoundedSpace X)
lean_invariant: TopologyByExample.WeaklyCompactBoundedSpace.invariant
forms:
  adjective: weakly compact-bounded
  predicate: is weakly compact-bounded
  negation: is not weakly compact-bounded
  plural: are weakly compact-bounded
  plural_negation: are not weakly compact-bounded
---
## Definition

A space $X$ is **weakly compact-bounded** if for every sequence $(U_n)$
of nonempty open sets some compact set $K\subseteq X$ meets $U_n$ for
infinitely many indices $n$.

## Motivation

[Total countable compactness](../theorems/totally-countably-compact-implies-weakly-compact-bounded.md)
supplies a compact witness even if the open sets are replaced by arbitrary
nonempty sets. Restricting the test to open sets still suffices to
[preserve pseudocompactness in products](../theorems/product-pseudocompact-weakly-compact-bounded.md).
In an [anticompact space](../theorems/anticompact-weakly-compact-bounded-recurring-point.md)
the witness reduces to a single recurring point.
