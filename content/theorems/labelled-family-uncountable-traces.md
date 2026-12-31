---
name: 'Uncountably many infinite intersections of every label'
kind: general
concerns:
  properties: [countable-extent, pseudonormal]
status: lean
lean: TopologyByExample.Alpha.Slice.uncountable_trace
---
## Statement

Fix the [labelled maximal almost disjoint family](countable-slicing-of-mad-family.md)
$\mathcal M$. If $T\subseteq\mathbb N$ meets infinitely many members of
$\mathcal M$ in infinite sets, then for each label $m$ it meets
**uncountably** many members of label $m$ in infinite sets.

## Proof

Call such a $T$ positive. The labelling gives infinitely many members
of label $m$ meeting $T$ infinitely. If they can be enumerated as
$a_0,a_1,\ldots$, let $Q_n=T\setminus\bigcup_{j\le n} a_j$.
Each $Q_n$ remains positive by almost disjointness.

The [positive pseudointersection argument](countable-slicing-of-mad-family.md)
gives a positive $S$ with $S\setminus Q_n$ finite for all $n$. Removing
finitely many points we may take $S\subseteq T$. Some member of label $m$
meets $S$ infinitely. It must be an $a_j$, but $S\cap a_j\subseteq S\setminus Q_j$
is finite. $\blacksquare$
