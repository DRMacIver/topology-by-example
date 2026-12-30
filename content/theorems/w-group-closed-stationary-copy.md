---
name: Closed stationary subspaces of W-group subspaces
kind: general
concerns: {properties: [embeds-in-w-group, locally-countable, countable-extent]}
status: lean
lean: TopologyByExample.ChartOrdinal.ClosedIntersection.stationary_copy
---
## Statement

Let $X$ be an uncountable [locally countable](../properties/locally-countable.md)
[$T_1$](../properties/t1.md) space in which any two uncountable closed
sets meet. If $X$ [embeds in a $W$-group](../properties/embeds-in-w-group.md),
then $X$ contains a closed copy of a
[stationary](../glossary/club-and-stationary-sets.md) subset of $\omega_1$
with the order subspace topology.

## Proof

Take an injection $a:\omega_1\to X$. The intersection assumption
implies countable extent, since an uncountable closed discrete
set could be split into two uncountable closed pieces. Thus the
cuts admitting a [left cluster point](ordinal-sequence-stationary-clusters.md)
form a stationary set $A$. By [reflection in a $W$-group](intersecting-closed-sets-w-group-cuts.md)
applied to the identity, on a closed unbounded set $C$ all such
cluster points are actual left limits. These are unique since
$X$ is Hausdorff. Denote them by $p_c$.

For each $c\in A\cap C$ take a countable neighbourhood of $p_c$
and bound the indices of $a$ meeting it by $r(c)$. Extend $r$
arbitrarily to the other indices. Thin $C$ to a closed unbounded
set on which $r(c)<d$ for every $c<d$ with $d\in C$.
Then $p_c\ne p_d$ for $c<d$ in $S=A\cap C$, since a left tail
at $d$ misses the neighbourhood of $p_c$.

The map $c\mapsto p_c$ on $S$ is continuous. Given an open
neighbourhood of $p_c$, choose a closed neighbourhood $V$ inside
it by regularity. For some $b<c$, the terms $a(z)$ with $b<z<c$
lie in $V$. Hence $p_d\in V$ for $d\in S\cap(b,c]$.

To see that the map is closed, let $B$ be relatively closed in
$S$ and $x$ an accumulation point of its image. The least-cut
argument in the [cluster point lemma](ordinal-sequence-stationary-clusters.md)
gives a $d=\sup(B\cap[0,d))$ such that every neighbourhood of
$x$ meets the image of $B\cap(b,d)$ for each $b<d$. In particular
$d\in C$. If an open neighbourhood of $x$ contains a $p_c$ with
$b<c<d$, it contains an $a(z)$ with $b<z<c$. Thus $x$ is a left
cluster point at $d$, so $d\in S$ and $x=p_d$. Relative closedness
gives $d\in B$, as required. $\blacksquare$
