---
name: Intersections of infinite subfamilies of ω-covers of a δ-space
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.pytkeev_refinement
---
## Statement

A space $X$ has the *$\delta$ property* if for every open
[$\omega$-cover](gamma-and-omega-covers.md) of $X$, each family of
subsets of $X$ containing the cover and closed under sequential lower
limits contains $X$. The lower limit of a sequence consists of the
points belonging to all sufficiently late terms.

If $X$ has the $\delta$ property and $\mathcal U$ is an open
$\omega$-cover of $X$, there are infinite subfamilies
$\mathcal V_n\subseteq\mathcal U$ for $n\in\mathbb N$ such that
the sets $\bigcap\mathcal V_n$ form an $\omega$-cover of $X$.

## Proof

Consider the family of all subsets $S$ of $X$ satisfying either of
the following conditions.

1. Some member of $\mathcal U$ contains $S$.
2. There are infinite subfamilies $\mathcal V_n\subseteq\mathcal U$
   such that every finite subset of $S$ lies in some
   $\bigcap\mathcal V_n$.

The family contains $\mathcal U$. Let $S$ be the lower limit of
a sequence $S_k$ in the family. If infinitely many $S_k$ satisfy (2),
collect all their witnessing subfamilies in a single sequence.
Every finite subset of $S$ lies in all sufficiently late $S_k$,
so this sequence witnesses (2) for $S$.

Otherwise all sufficiently late $S_k$ satisfy (1). For each $n$ put
$$
\mathcal V_n=\{U\in\mathcal U:S_k\subseteq U\text{ for some }k\ge n\}.
$$
If all these subfamilies are infinite, they witness (2) for $S$.
If some $\mathcal V_n$ is finite and none of its members contains
$S$, choose a point of $S$ missed by each member. A sufficiently
late $S_k$ contains all the chosen points and is contained in a
member of $\mathcal V_n$, a contradiction.

The $\delta$ property puts $X$ in the family. Since the cover
members are proper, (1) fails for $X$ and (2) gives the required
$\omega$-cover. $\blacksquare$
