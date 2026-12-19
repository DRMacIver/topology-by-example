---
name: Covering tuples in a compact set by single choices
kind: general
concerns:
  properties: [rothberger, omega-rothberger, compact]
status: lean
lean: TopologyByExample.CoverGames.select_compact_tuples
---
## Statement

Let $X$ be [Rothberger](../properties/rothberger.md), let $K\subseteq X$
be compact and let $(\mathcal U_j)_{j\in\mathbb N}$ be a sequence of
[$\omega$-covers](../properties/omega-rothberger.md) of $X$. Fix a
finite set $E\subseteq X$ and a natural number $r$.

There are choices $U_j\in\mathcal U_j$ and a finite set of indices
$I$ such that every $U_j$ with $j\in I$ contains $E$, and for each
$r$-tuple of points of $K$ some $U_j$ with $j\in I$ contains all
its entries.

## Proof

We induct on $r$, allowing $E$ and the covers to vary. It suffices
to choose members at the indices used, since all remaining choices
can be made arbitrarily. For $r=0$ choose a single member of
$\mathcal U_0$ containing $E$.

For the induction step, partition the indices into infinitely many
infinite sets $B_n$. For each $n$ and each $x\in X$ apply the
induction hypothesis on $B_n$ with $E\cup\{x\}$ in place of $E$.
Write $V(n,x)$ for the intersection of the finitely many members
selected there. This is an open neighbourhood of $x$.

By the Rothberger property choose $x_n$ so that the $V(n,x_n)$
cover $X$. Retain finitely many of them covering $K$ and use the
corresponding selections on their disjoint sets of indices. Given
an $(r+1)$-tuple in $K$, put its first entry in a retained
$V(n,x_n)$. Among the choices defining this intersection, one
contains all the remaining entries. It contains the first as well,
and all these choices contain $E$. $\blacksquare$
