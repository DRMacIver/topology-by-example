---
name: Single choices from finite blocks in $k$-Lindelöf spaces
kind: general
concerns:
  properties: [k-lindelof, compact]
status: lean
lean: TopologyByExample.CoverGames.compactTraces.select_of_blocks
---
## Statement

Let $f\colon\mathbb N\to X$ be a sequence in a
[$k$-Lindelöf](../properties/k-lindelof.md) space. Suppose that for
each $n$ we have a nonempty $P_n\subseteq\mathbb N$ and a finite set
$F_n\subseteq P_n$. If $\bigcup_n f[F_n]$ lies in no compact subset
of $X$, then one can choose $i_n\in P_n$ so that $\{f(i_n):n\in\mathbb N\}$
also lies in no compact subset.

## Proof

Put $D_n=f[F_n]$. Consider all open sets $U$ such that
$D_n\not\subseteq U$ for infinitely many $n$. These form a $k$-cover.
Indeed, if some compact $K$ lay in none of them, every open set
containing $K$ would contain all sufficiently late $D_n$. Then
$K\cup\bigcup_n D_n$ would be compact. In any open cover finitely
many members cover $K$, and their union leaves only finitely many
points to cover.

Take a countable $k$-subcover and list its members as $U_m$, allowing
repetitions. Recursively choose strictly increasing $n_m$ with
$D_{n_m}\not\subseteq U_m$, and pick $i_{n_m}\in F_{n_m}$ with
$f(i_{n_m})\notin U_m$. Fill the unused positions from their $P_n$
arbitrarily. Any compact set lies in some $U_m$ and therefore misses
the corresponding chosen point. $\blacksquare$
