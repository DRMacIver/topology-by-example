---
name: Totally countably compact
role: secondary
counted: false
lean: (TopologyByExample.TotallyCountablyCompactSpace X)
lean_invariant: TopologyByExample.TotallyCountablyCompactSpace.invariant
forms:
  adjective: totally countably compact
  predicate: is totally countably compact
  negation: is not totally countably compact
  plural: are totally countably compact
  plural_negation: are not totally countably compact
---
## Definition

A space $X$ is **totally countably compact** if for every sequence
$(x_n)_{n\in\mathbb N}$ there is a compact set $K\subseteq X$
such that $x_n\in K$ for infinitely many indices $n$.

Equivalently, each sequence has a subsequence contained in a compact set.
In a [$KC$-space](../theorems/totally-countably-compact-kc-closure.md) this
is the same as asking for a subsequence whose range has compact closure.

## Motivation

This condition captures a common feature of
[sequentially compact](../theorems/sequentially-compact-implies-totally-countably-compact.md)
and [ω-bounded](../theorems/omega-bounded-implies-totally-countably-compact.md)
spaces. In both cases the [product with any countably compact space](../theorems/product-countably-compact-totally-countably-compact.md)
remains countably compact. In a [$k_1$-space](../theorems/countably-compact-k1-space-imply-totally-countably-compact.md)
countable compactness itself already suffices for this conclusion.
