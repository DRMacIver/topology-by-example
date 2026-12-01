---
value: true
status: lean
lean: TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
---
## Proof

Suppose a path joins $a<b$, and let $n$ be their first differing coordinate. For each $t\in(a_n,b_n)$, form two sequences with their common prefix, coordinate $t$ at $n$, and constant tails zero and one. The open interval between these sequences is nonempty. These intervals are pairwise disjoint, since every point in one has $n$th coordinate $t$. Each contains a point between $a$ and $b$. The path image is connected and therefore contains the order interval $[a,b]$, so its inverse image of each of these open intervals is nonempty. This gives uncountably many pairwise disjoint nonempty open subsets of $[0,1]$, contradicting its countable chain condition. Hence distinct points cannot be joined by a path. $\blacksquare$
