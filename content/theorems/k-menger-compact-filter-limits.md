---
name: Compact bounds from compact sets of limits
kind: general
concerns:
  properties: [k-menger, compact, lindelof, sigma-relatively-compact]
status: lean
lean: TopologyByExample.CoverGames.CompactBounds.of_compact_limits
---
## Statement

Suppose $X$ is [$k$-Menger](../properties/k-menger.md) and the set of
limits of each proper [filter](../glossary/filter-and-ultrafilter.md)
on $X$ is [compact](../properties/compact.md) with
[Lindelöf](../properties/lindelof.md) complement.
If every open cover of $X$ has a finite subfamily covering $B\subseteq X$,
then $B$ lies in a compact subset of $X$.

## Proof

Suppose first that $f\colon\mathbb N\to B$ has range in no compact
subset of $X$. Call $A\subseteq\mathbb N$ positive if $f[A]$ lies in
no compact set. The nonpositive sets form a proper ideal, so there
is an ultrafilter $p$ on $\mathbb N$ all of whose members are positive.

Let $L$ be the set of limits of the image filter $f_*p$.
Each point outside $L$ has an open neighbourhood whose inverse
image lies outside $p$. Take countably many such open sets $V_i$
covering $X\setminus L$, adding empty sets if necessary.
Each set
$$P_n=\{j:f(j)\notin V_0\cup\cdots\cup V_n\}$$
belongs to $p$. By
[positive selection for compact traces](compact-traces-select-k-menger.md),
choose $g(n)\in P_n$ so that the range $D$ of $g$ is positive.
For each $i$ only finitely many indices in $D$ map into $V_i$.

Some open set $U$ containing $L$ misses $f(j)$ for infinitely many
$j\in D$. Otherwise $L\cup f[D]$ would be compact, since the union
of any finite subfamily covering $L$ would leave at most finitely
many more points to cover. But $U$ together with the $V_i$ covers
$X$, and no finite subfamily covers $B$. This contradiction proves
that each sequence in $B$ has a compact bound.

If $B$ itself had no compact bound, the open sets missing at least
one point of $B$ would form a $k$-cover. Indeed, the intersection
of all open supersets of a compact set $K$ is compact, since any
open union covering $K$ also covers the intersection.
Take a [countable $k$-subcover](k-menger-implies-k-lindelof.md)
and choose one missed point of $B$ for each member. A compact set
containing these chosen points could lie in none of the members,
a contradiction. $\blacksquare$
