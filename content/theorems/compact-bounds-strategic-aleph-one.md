---
name: Compact bounds in strategically $k$-Menger spaces of size $\aleph_1$
kind: general
concerns:
  properties: [cardinality-aleph-one, strategically-k-menger]
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.of_alephOne
---
## Statement

Let $X$ be [strategically $k$-Menger](../properties/strategically-k-menger.md)
of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md).
If every open cover of $X$ has a finite subfamily
covering $B\subseteq X$, then some compact subset of $X$ contains $B$.

## Proof

The strategy makes $X$ [$k$-Menger](strategically-k-menger-implies-k-menger.md)
and hence [$k$-Lindelöf](k-menger-implies-k-lindelof.md).
In particular $X$ is [Lindelöf](k-lindelof-implies-lindelof.md).
Thus every subsequence of a sequence in $B$ has a further
[subsequence converging in $X$](aleph-one-lindelof-subsequence.md).
Its range together with its limit is compact.

By the [compact bound for sequences](compact-bounds-strategic-sequences.md),
every sequence in $B$ therefore has its range in a compact set.

Suppose no compact set contains $B$. The open sets missing at least
one point of $B$ then form a $k$-cover. Indeed, the intersection of
all open sets containing a given compact set is compact, so some
such open set misses a point of $B$. Take a countable $k$-subcover
$(U_n)$ and choose $x_n\in B\setminus U_n$. A compact set containing
the sequence $(x_n)$ lies in none of the $U_n$, a contradiction. $\blacksquare$
