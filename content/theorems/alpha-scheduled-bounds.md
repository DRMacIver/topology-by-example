---
name: 'One function eventually dominates the bounds at only countably many labels'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.Bounds.countable_dominated
---
## Statement

Let $S=\omega_2$, the least [ordinal](../glossary/ordinal-and-cofinality.md)
of cardinality $\aleph_2$. Fix a map $b:\mathbb N\to S$ and, for
each $s\in S$, maps
$$
 e_s:\mathbb N\to S,\qquad g_s:\mathbb N\to\mathbb N.
$$
Call the members of $b[\mathbb N]$ the *base labels*.
Write $[S]^{<\omega}$ for the finite subsets of $S$.

The *list conditions* on $b,e$ are the following.

1. At every label $s$ outside the base, $e_s(k)<s$ for all $k$.
2. For every $u:\mathbb N\to S$ and $a\in S$ there is an $s>a$
   with $u[\mathbb N]\subseteq e_s[\mathbb N]$.

The *bound condition* on $b,e,g$ requires that for each
$h:\mathbb N\times[S]^{<\omega}\to\mathbb N$ there be a function
$d:S\to\mathbb N$ with the following property. For every $m\in\mathbb N$
there are $n>m$ and $F\in[S]^{<\omega}$ such that every
$s\notin F$ with $d(s)\le n$ is outside the base and satisfies
$$
 g_s(k)\ge h(n,F)\qquad
 \text{whenever } k=n\ \text{or}\ n<d(e_s(k)).
$$

The *row bounds principle* asserts the existence of an **injective**
$b$ and families $e,g$ satisfying both the list conditions and the
bound condition. The *row bounds hypothesis* is this principle
together with $\mathfrak c=2^{\aleph_0}\le\aleph_2$.

Suppose just that $b,e,g$ satisfy the bound condition. For every
$f:\mathbb N\to\mathbb N$ the set of labels $s$ for which
[$g_s\le^* f$](bounding-dominating-splitting-numbers.md) is countable.

## Proof

Apply the bound condition to $h(n,F)=f(n)+1$. Take the resulting
$d$ and, for each $m$, choose witnesses $n_m>m$ and $F_m$.
If $s\notin\bigcup_m F_m$, every $m\ge d(s)$ gives
$$
 g_s(n_m)\ge f(n_m)+1
$$
by the clause $k=n_m$. Since these arguments are arbitrarily
large, $f$ does not eventually dominate $g_s$. So all labels in
question belong to the countable union of the finite $F_m$.
$\blacksquare$

This clause gives [bounds on three cardinal characteristics](alpha-scheduled-cardinals.md).
The clause involving $d(e_s(k))$ gives
[finite coverage in a family of sets on the grid](alpha-scheduled-bipolar.md).

The [countable chain condition forcing](alpha-bounds-forcing.md)
gives [consistency of the hypothesis](alpha-bounds-consistent.md).
It can also be combined with
[small uniformity and large covering for category](alpha-bounds-category.md).

The same hypothesis gives [a diagonal comparison](alpha-interval-columns.md)
and [a generalised tower](alpha-interval-tower.md). See also the
[comparison at fixed cardinal values](alpha-bounds-diagram.md).
