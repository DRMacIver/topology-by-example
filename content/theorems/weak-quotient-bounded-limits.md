---
name: 'Countable $cs^*$-character of countable-to-one quotients with boundedly many simultaneous limits'
kind: general
concerns:
  properties: [weakly-first-countable, t1, finite-dimensional, unique-sequential-limits]
status: lean
lean: TopologyByExample.RadialMore.Weak.csStar_bounded
---
## Statement

Let $q:X\to Y$ be a countable-to-one quotient map, with $X$
[weakly first countable](../properties/weakly-first-countable.md)
and $Y$ [$T_1$](../properties/t1.md). Suppose there is a uniform finite
bound on the number of points to which any infinite subset of $Y$
converges. Then $Y$ has
[countable $cs^*$-character](alpha-4-countable-cs-star.md).

## Proof

Choose a decreasing weak base $B_n(p)$ on $X$ and put
$D_n(p)=q[B_n(p)]$. A set $U$ in $Y$ is open exactly when, for each
$p$ with $q(p)\in U$, some $D_n(p)$ lies in $U$. This is the weak
base test on $q^{-1}(U)$.

At $y\in Y$ take the countable family of all $D_n(p)$ with $q(p)=y$.
Let an infinite set $S$ converge to $y$, meaning that each neighbourhood
of $y$ misses only finitely many of its points. We may remove $y$ from $S$.
We claim that for some $p$ over $y$ every $D_n(p)$ meets $S$ infinitely.
Otherwise each $p$ over $y$ has a $D_n(p)$ missing $S$ entirely, since
a later set can avoid a finite intersection by the $T_1$ property.

*One more limit.* Suppose $T\subseteq S$ is infinite and converges
also to every point of a finite set $F$ missing $y$. Start with $T=S$
and $F=\varnothing$. The set $Y\setminus(T\cup F)$ contains $y$ and
is not open. Hence for some $p$ over this set every $D_n(p)$ meets
$T\cup F$. Since $F$ is closed, the sets $D_n(p)$ eventually miss $F$
and hence meet $T$. Thus $q(p)\ne y$ by the preceding paragraph.
Pick a point of $T$ in each of these later sets.
The sequence converges to $q(p)$ by the open set test and has infinite
range, since a finite range would be closed and $q(p)\notin T$.
Its range still converges to every point of $F$.

Iteration gives arbitrarily many simultaneous limits, contrary to the
bound. This proves the claim. Given an open neighbourhood of $y$, a
sufficiently late $D_n(p)$ for this $p$ lies inside it and meets $S$
infinitely, as required. $\blacksquare$
