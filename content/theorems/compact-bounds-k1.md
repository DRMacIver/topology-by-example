---
name: Compact bounds in $k_1$-spaces with $k$-cover selections
kind: general
concerns:
  properties: [k1-space, strategically-k-menger, k-rothberger]
status: lean
lean: TopologyByExample.CoverGames.CompactBounds.of_kOne
---
## Statement

Let $X$ be a [$k_1$-space](../properties/k1-space.md) that is both
[strategically $k$-Menger](../properties/strategically-k-menger.md) and
[$k$-Rothberger](../properties/k-rothberger.md). If every open cover
of $X$ has a finite subfamily covering $B\subseteq X$, then $B$ lies
in a compact subset of $X$.

## Proof

Suppose $f:\mathbb N\to B$ has an infinite set $s$ of indices with no
infinite subset whose image lies in a compact set. For each compact
$K$ only finitely many $i\in s$ have
$\overline{\{f(i)\}}\cap K\ne\varnothing$, since those $f(i)$ lie in
the saturation of $K$, which is compact.

Put $D_m=\bigcup_{i\in s,\,i\ge m}\overline{\{f(i)\}}$. Its trace on
every compact $K$ is a finite union of relatively closed sets, so
$D_m$ is closed by compact coherence. Applying the finiteness
observation to singletons shows that the complements of the $D_m$
cover $X$. No finite subfamily covers $B$, since a sufficiently late
term indexed by $s$ belongs to every corresponding $D_m$. This is a
contradiction.

By the [compact bound for sequences](compact-bounds-sequences-k-games.md),
each sequence in $B$ therefore has range contained in some compact set.

If $B$ itself had no compact bound, the open sets missing at least one
point of $B$ would form a $k$-cover. Indeed, no compact set has a
saturation containing $B$, since the saturation is compact.
Apply the $k$-Rothberger property to the constant sequence of these
covers to obtain a countable $k$-subcover $(U_n)$. Pick
$x_n\in B\setminus U_n$. A compact set containing all the $x_n$
would lie in none of the $U_n$, a contradiction. $\blacksquare$
