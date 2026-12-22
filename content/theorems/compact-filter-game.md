---
name: Compact members of filters in a $k$-Menger space
kind: general
concerns:
  properties: [k-menger, compact]
status: lean
lean: TopologyByExample.CoverGames.canHitCompact_iff
---
## Statement

Let $\mathcal F$ be a filter on a [$k$-Menger](../properties/k-menger.md)
space $X$. In each round one player names a member of $\mathcal F$ and
the other chooses a point in it. The first player may use all previous
replies. There is a compact set $K$ for which the first player can force
the replies to meet every open neighbourhood of $K$ if and only if
$\mathcal F$ has a compact member. A move leaving no legal reply wins
immediately.

## Proof

*From a compact member to a strategy.* A compact member can serve as
the target and as every move.

*From a strategy to a compact member.* Fix a winning strategy $U$ with target $K$, writing $U(t)$
for its move after the list $t$ of replies. Extend $U$ arbitrarily with
values in the filter to lists that cannot occur. Suppose the filter
has no compact member. By upward closure every member is unbounded,
meaning that no compact subset of $X$ contains it.

Every unbounded set $A$ contains a countable unbounded subset. Indeed,
the complements of the closures of its singletons form a $k$-cover.
For compact $C$ the intersection of its open neighbourhoods is compact,
since any finite open cover of $C$ covers the intersection as well.
Choose $a\in A$ outside the intersection. Some open neighbourhood of $C$
misses $a$ and hence $\overline{\{a\}}$. Applying $k$-Menger selection to this
constant cover gives a countable $k$-subcover. Choose a defining point
for each selected set. If the chosen points lay in a compact set, no
selected set could contain it.

Starting with $D_0=\varnothing$, form $D_{m+1}$ by adjoining to $D_m$ a
countable unbounded subset of each finite intersection of moves $U(t)$
for lists $t$ in $D_m$. There are only countably many such intersections
and each is a filter member. Thus $D=\bigcup_m D_m$ is countable. Every
finite intersection of moves after lists in $D$ has unbounded trace on
$D$, since all entries occur together at some stage.

Enumerate the finite lists in $D$ as $(t_i)$, allowing repetitions.
For every open neighbourhood $V$ of $K$ some $D\cap U(t_i)$ lies in $V$.
Otherwise the second player could reply in $D\setminus V$ forever.
Consequently $D\cap\bigcap_{i<n}U(t_i)$ is eventually contained in
each such $V$. The [compact bound for sequences](compact-bound-eventual-k-menger.md)
contradicts unboundedness of these traces. $\blacksquare$
