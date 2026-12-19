---
name: Detecting closed sets by filters on a countable set implies countable tightness
kind: general
concerns:
  properties: [countable-tightness]
status: lean
lean: TopologyByExample.ClosedByFilters.countablyTight
---
## Statement

Let $\mathcal F$ be a family of proper filters on a countable set $J$.
Suppose every $C\subseteq X$ containing all limits in $X$ of maps $J\to C$
along the filters in $\mathcal F$ is closed. Then $X$ has
[countable tightness](../properties/countable-tightness.md).

A limit of $f$ along $q$ is a point whose every neighbourhood has
inverse image under $f$ belonging to $q$.

## Proof

Given $A\subseteq X$, let $C$ be the union of the closures of its
countable subsets. For each $f:J\to C$ choose countable $B_j\subseteq A$
with $f(j)\in\overline{B_j}$. Then $B=\bigcup_j B_j$ is countable
and $f$ takes values in $\overline B$. Every limit of $f$ along a
proper filter lies in $\overline B\subseteq C$, since a neighbourhood
missing $\overline B$ has empty inverse image. Thus $C$ is closed.
It contains $A$ and so contains $\overline A$. $\blacksquare$
