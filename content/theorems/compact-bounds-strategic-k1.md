---
name: Compact bounds in strategically $k$-Menger $k_1$-spaces
kind: general
concerns:
  properties: [k1-space, strategically-k-menger]
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.of_kOne
---
## Statement

Let $X$ be a [strategically $k$-Menger](../properties/strategically-k-menger.md)
[$k_1$-space](../properties/k1-space.md). If every open cover of $X$ has a finite subfamily
covering $B\subseteq X$, then some compact subset of $X$ contains $B$.

## Proof

Consider a sequence $(x_n)$ in $B$. Suppose there is an infinite
set $S$ of indices such that each compact set contains $x_n$ for
only finitely many $n\in S$. The *saturation* of a set is the
intersection of all open sets containing it. The saturation of a
compact set $K$ is compact, since a finite union of open sets
covering $K$ also covers its saturation. Whenever
$\overline{\{x_n\}}$ meets $K$, the point $x_n$ belongs to this
saturation.

It follows that
$$D_m=\bigcup_{n\in S,\,n\ge m}\overline{\{x_n\}}$$
meets each compact set in a relatively closed set, so $D_m$ is closed.
Each point lies outside some $D_m$, by applying the finiteness condition
to its saturation. The complements of the $D_m$ cover $X$, yet no
finite subfamily covers $B$ since $S$ is unbounded. This is impossible.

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
