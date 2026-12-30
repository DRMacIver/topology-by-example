---
name: Recognizing intersection of uncountable closed sets by real functions
kind: general
concerns: {properties: [normal, functionally-countable, countable-extent]}
status: lean
lean: TopologyByExample.ChartOrdinal.closedIntersection_iff
---
## Statement

In an uncountable [normal](../properties/normal.md) [$T_1$](../properties/t1.md)
space $X$, the following are equivalent.

* Any two uncountable closed sets intersect.
* Every continuous real function on $X$ is constant outside a
  countable set.

## Proof

Suppose uncountable closed sets intersect. For $f:X\to\mathbb R$
continuous, [remove a countable set](intersecting-closed-sets-uniformity.md)
for each positive integer $n$ so the values of $f$ on the remainder
differ by less than $1/n$. Removing the countable union of the
exceptional sets leaves a nonempty set on which $f$ is constant.

Conversely, normality would give a continuous function taking
values $0$ and $1$ respectively on disjoint uncountable closed
sets. Every real number then differs from the function on an
uncountable set. $\blacksquare$
