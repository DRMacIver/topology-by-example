---
name: Compact bounds in σ-compact spaces with a $k$-Menger strategy
kind: general
concerns:
  properties: [sigma-compact, strategically-k-menger]
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.of_sigmaCompact
---
## Statement

Let $X$ be [σ-compact](../properties/sigma-compact.md) and
[strategically $k$-Menger](../properties/strategically-k-menger.md).
If every open cover of $X$ has a finite subfamily covering $B\subseteq X$,
then some compact subset of $X$ contains $B$.

## Proof

For a sequence in $B$, every infinite set of indices has an
[infinite subset with compactly bounded image](sigma-compact-infinite-compact-traces.md).
The [compact bound for sequences](compact-bounds-strategic-sequences.md)
therefore puts the whole range inside a compact set.

Suppose no compact set contains $B$. The open sets missing at least
one point of $B$ form a $k$-cover. Indeed, the intersection of all open
sets containing a compact set is itself compact, since every open union
covering the set covers that intersection.

The strategy gives the [$k$-Menger property](strategically-k-menger-implies-k-menger.md)
and hence [$k$-Lindelöfness](k-menger-implies-k-lindelof.md).
Take a countable $k$-subcover $(U_n)$ and choose $x_n\in B\setminus U_n$.
A compact set containing all $x_n$ lies in none of the $U_n$, a
contradiction. $\blacksquare$
