---
name: 'Countably generated filters inside convergent ultrafilters on $\sigma$-discrete spaces'
kind: general
concerns:
  properties: [completely-normal, t1, sigma-discrete]
status: lean
lean: TopologyByExample.Alpha.countablyGenerated_of_discrete_cover
---
## Statement

Let $X$ be a [completely normal](../properties/completely-normal.md)
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$T_1$](../properties/t1.md) space. Call a set $V$ *relatively compact*
if every open cover of $X$ has a finite subfamily covering $V$.

Suppose an [ultrafilter](../glossary/filter-and-ultrafilter.md) $p$
converges to $x$ and contains both a countable set $C$ and a relatively
compact set $V$. Then $p$ contains a filter converging to $x$ with a
countable base.

## Proof

We construct a countable family of closed sets in $p$ whose intersection
is contained in $\{x\}$.

*One discrete subspace.* Let $D\subseteq\overline C$ be discrete.
For each $d\in D$ choose a closed neighbourhood $H_d$ with
$H_d\cap D=\{d\}$. This uses regularity, since $X$ is
[normal](completely-normal-implies-normal.md) and $T_1$.
The traces $C\cap H_d$ distinguish the points of $D$. Indeed, for
$d\ne e$ in $D$, the neighbourhood $H_d\setminus H_e$ of $d$ meets $C$.

For each $c\in C$ partition $D$ according as $c\in H_d$ or
$c\notin H_d$. Neither part meets the closure of the other, by
discreteness. Complete normality gives disjoint open sets containing
the two parts. At least one of those open sets is outside $p$.
Its closed complement $P_c$ belongs to $p$ and misses one part.

The set $D\cap\bigcap_{c\in C}P_c$ has at most one point, since all
its points have the same trace. If this point exists and differs from
$x$, add a closed neighbourhood of $x$ missing it. This neighbourhood
also belongs to $p$.

*The filter.* Cover $\overline C$ by countably many discrete subspaces
and combine their families of closed sets. Adjoin $\overline C$ itself.
The resulting countable family $\mathcal F$ has intersection contained
in $\{x\}$.

For each open neighbourhood $W$ of $x$, the set $W$ and the complements
of the members of $\mathcal F$ cover $X$. Finitely many suffice to
cover $V$. Thus $V$ intersected with finitely many members of
$\mathcal F$ is contained in $W$. These finite intersections with $V$
form a countable base of the required filter. $\blacksquare$
