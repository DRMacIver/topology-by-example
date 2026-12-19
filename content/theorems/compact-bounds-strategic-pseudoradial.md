---
name: Compact bounds in strategically $k$-Menger pseudoradial spaces
kind: general
concerns:
  properties: [pseudoradial, strategically-k-menger]
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.of_pseudoradial
---
## Statement

Let $X$ be a [strategically $k$-Menger](../properties/strategically-k-menger.md)
[pseudoradial space](../properties/pseudoradial.md). If every open cover of $X$ has a finite subfamily
covering $B\subseteq X$, then some compact subset of $X$ contains $B$.

## Proof

Every sequence in $B$ has a cluster point in $X$. Otherwise each
point has an open neighbourhood containing only finitely many terms,
counted with multiplicity, and finitely many such neighbourhoods cover
$B$. By [pseudoradiality](pseudoradial-cluster-subsequence.md) some
subsequence converges in $X$. Its terms together with its limit form
a compact set. This argument applies to every subsequence.

By the [compact bound for sequences](compact-bounds-strategic-sequences.md),
every sequence in $B$ therefore has its range in a compact set.

The strategy makes $X$ [$k$-Menger](strategically-k-menger-implies-k-menger.md)
and hence [$k$-Lindelöf](k-menger-implies-k-lindelof.md).
Suppose no compact set contains $B$. The open sets missing at least
one point of $B$ then form a $k$-cover. Indeed, the intersection of
all open sets containing a given compact set is compact, so some
such open set misses a point of $B$. Take a countable $k$-subcover
$(U_n)$ and choose $x_n\in B\setminus U_n$. A compact set containing
the sequence $(x_n)$ lies in none of the $U_n$, a contradiction. $\blacksquare$
