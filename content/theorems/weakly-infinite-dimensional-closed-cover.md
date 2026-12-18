---
name: Weak infinite dimension and countable closed covers
kind: general
concerns:
  properties: [completely-normal, weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.WeaklyInfiniteDimensionalSpace.of_closed_cover
---
## Statement

A [completely normal](../properties/completely-normal.md) space $X$ covered
by countably many closed [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md)
subspaces is weakly infinite-dimensional.

## Proof

Let $D_k$ be the closed subspaces and $(A_n,B_n)$ a sequence of pairs
of disjoint closed sets in $X$. Split the indices into disjoint infinite
sets $I_k$. For $n\in I_k$ restrict the pair to $D_k$. Choose partitions
in $D_k$ whose intersection over $I_k$ is empty. Thus there are disjoint
relatively open sets $P_n,Q_n$ containing $A_n\cap D_k,B_n\cap D_k$
respectively, and the sets $P_n\cup Q_n$ for $n\in I_k$ cover $D_k$.

The sets $A_n\cup P_n$ and $B_n\cup Q_n$ are separated in $X$.
Indeed the closure of $P_n$ lies in $D_k$ and misses $Q_n$, so it
misses $B_n$ as well. The same argument applies with the two sides
exchanged. Complete normality gives disjoint open neighbourhoods
$U_n,V_n$ of these sets. The complements of $U_n\cup V_n$ are
partitions in $X$, and every point of each $D_k$ is omitted by at
least one of them. $\blacksquare$
