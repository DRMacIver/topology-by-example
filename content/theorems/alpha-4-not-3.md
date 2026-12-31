---
name: 'Thinning the witnesses to $\alpha_4$ without $\alpha_3$'
kind: general
concerns:
  properties: [alpha-4, alpha-3]
status: lean
lean: TopologyByExample.Alpha.four_not_three
---
## Statement

Suppose $X$ has [$\alpha_4$](../properties/alpha-4.md) and fails
[$\alpha_3$](../properties/alpha-3.md). At some $x$ there are pairwise
disjoint countably infinite sets $S_n$ converging to $x$ such that
every set converging to $x$ meets only finitely many $S_n$ in
infinite sets.

Choose an infinite sequence of distinct indices $n_i$, $i\in\mathbb N$,
and any infinite $T_i\subseteq S_{n_i}$.
There are an infinite set of indices $I$, a neighbourhood $U$ of $x$
and a set $A\subseteq U$ converging to $x$ such that, for every
$i\in I$, the set $T_i$ meets both $A$ and $X\setminus U$.

Thus on the very same infinite subfamily one can select one point per
set so that the selection converges to $x$, and also one point per set
so that the selection misses a fixed neighbourhood of $x$.

## Proof

Take a family witnessing failure of $\alpha_3$ at $x$. Thin its members
to disjoint infinite sets $S_n$ by visiting each index infinitely often
and choosing a fresh point each time. A convergent set meeting infinitely
many $S_n$ in infinite sets would still do so after intersection with
the countable union of the original family, contradicting the choice
of that family.

Some neighbourhood $U$ of $x$ must miss a point of $T_i$ for infinitely
many $i$. Otherwise every neighbourhood of $x$ would contain all but
finitely many $T_i$ in full and miss only finitely many points from each
remaining $T_i$. Their union would converge to $x$ and meet infinitely
many $S_n$ in infinite sets.

Restrict to the indices with $T_i\not\subseteq U$. Each $T_i\cap U$
is still infinite, so apply $\alpha_4$ to these intersections. Take the
resulting set as $A$ and the indices it meets as $I$. Disjointness
ensures that choosing one point in each $T_i\cap A$ and one in
each $T_i\setminus U$ gives the two claimed selections. $\blacksquare$
