---
name: Compact bounds in pseudoradial spaces with $k$-cover selections
kind: general
concerns:
  properties: [pseudoradial, strategically-k-menger, k-rothberger]
status: lean
lean: TopologyByExample.CoverGames.CompactBounds.of_pseudoradial
---
## Statement

Let $X$ be a [pseudoradial space](../properties/pseudoradial.md) that is both
[strategically $k$-Menger](../properties/strategically-k-menger.md) and
[$k$-Rothberger](../properties/k-rothberger.md). If every open cover
of $X$ has a finite subfamily covering $B\subseteq X$, then $B$ lies
in a compact subset of $X$.

## Proof

Every sequence in $B$ has a cluster point in $X$. Otherwise each
point would have an open neighbourhood meeting the sequence at only
finitely many indices, and finitely many such neighbourhoods would
cover $B$. The [subsequence theorem](pseudoradial-cluster-subsequence.md)
now gives a convergent subsequence. Its range together with its limit
is compact. The same argument applies to any subsequence.

By the [compact bound for sequences](compact-bounds-sequences-k-games.md),
each sequence in $B$ therefore has range contained in some compact set.

If $B$ itself had no compact bound, the open sets missing at least one
point of $B$ would form a $k$-cover. Indeed, no compact set has a
saturation containing $B$, since the saturation is compact.
Apply the $k$-Rothberger property to the constant sequence of these
covers to obtain a countable $k$-subcover $(U_n)$. Pick
$x_n\in B\setminus U_n$. A compact set containing all the $x_n$
would lie in none of the $U_n$, a contradiction. $\blacksquare$
