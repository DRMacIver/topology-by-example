---
name: Weak infinite dimension and countable covers
kind: general
concerns:
  properties: [completely-normal, weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_of_countable_union
---
## Statement

If a [completely normal](../properties/completely-normal.md) space $X$
is the union of countably many
[weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md)
subspaces, then $X$ is weakly infinite-dimensional. The subspaces need
not be closed.

## Proof

Let $X=\bigcup_k S_k$ and let $(A_n,B_n)$ be a sequence of disjoint
closed pairs in $X$. Divide the indices into infinite blocks $I_k$.
Enlarge each pair to disjoint closed neighbourhoods $U_n,V_n$ by normality.

For $n\in I_k$, restrict $U_n,V_n$ to $S_k$. Choose partitions in
$S_k$ whose intersection over $I_k$ is empty. Thus there are disjoint
relatively open sets $P_n,Q_n$ containing the respective traces, and
the sets $P_n\cup Q_n$ for $n\in I_k$ cover $S_k$.

In $X$, the sets $A_n\cup P_n$ and $B_n\cup Q_n$ are separated.
Indeed, $\overline{P_n}$ misses $Q_n$ by relative openness of $Q_n$
and misses $B_n$ because $P_n$ misses the neighbourhood $V_n$ of
$B_n$. The same argument applies with the two sides exchanged.
Complete normality gives disjoint open neighbourhoods of these
separated sets. The complements of their unions are partitions
between $A_n$ and $B_n$. For each $k$ the partitions indexed by
$I_k$ have no common point in $S_k$, so the total intersection
is empty. $\blacksquare$
