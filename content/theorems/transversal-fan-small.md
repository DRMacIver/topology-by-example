---
name: 'Point-countable bases with at most $\aleph_1$ isolated points'
kind: general
concerns:
  properties: [first-countable, t1]
status: lean
lean: TopologyByExample.TransversalFans.CountablePairs.pointCountable
references:
  - source: balogh-et-al-2000-weakly-uniform
    locator: 'Section 4, p. 14'
    note: 'The discussion credits Davis, Reed and Wage for the weakly uniform case. Countable incidence at pairs suffices here.'
---
## Statement

Let $X$ be [first countable](../properties/first-countable.md)
and [$T_1$](../properties/t1.md), with at most $\aleph_1$
isolated points. Suppose $X$ has a basis $\mathcal B$ in
which each pair of distinct points occurs together in at
most countably many members. Then $X$ has a point-countable
basis.

## Proof

First consider a nonisolated point $x$. From each set in
a countable open local base at $x$ choose a point $y_n$
different from $x$. Each member of $\mathcal B$ containing
$x$ contains some pair $x,y_n$. Thus only countably many
members contain $x$.

Well order the isolated points with each proper initial segment
below a point countable. From each member of $\mathcal B$
containing an isolated point remove its first such point.
The resulting sets are open by $T_1$. At nonisolated points
they still form local bases. Add the singletons of all
isolated points to obtain a basis for $X$.

If an isolated point $z$ belongs to one of the trimmed sets,
the original member contained $z$ and an earlier isolated point.
There are countably many choices for that earlier point, and
each choice gives at most countably many members. $\blacksquare$
