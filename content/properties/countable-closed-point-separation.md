---
name: Countable separation at closed points of the Kolmogorov quotient
role: secondary
counted: false
lean: TopologyByExample.CountableClosedPointSeparation (X)
lean_invariant: TopologyByExample.CountableClosedPointSeparation.congr
forms:
  noun: countable separation at closed points of the Kolmogorov quotient
  predicate: has countable separation at closed points of its Kolmogorov quotient
  negation: lacks countable separation at closed points of its Kolmogorov quotient
  plural: have countable separation at closed points of their Kolmogorov quotients
  plural_negation: lack countable separation at closed points of their Kolmogorov quotients
---
## Definition

Write $Q$ for the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $X$. The space $X$ has **countable separation at closed points of
the Kolmogorov quotient** if, whenever $p$ is a closed point of $Q$ and
$D\subseteq Q$ is a countable closed discrete set missing $p$, there are
disjoint open subsets of $Q$ containing $p$ and $D$ respectively.

Equivalently, each countable closed discrete subset of $Q$ admits
pairwise disjoint open neighbourhoods of its points. Indeed, such
neighbourhoods for $D\cup\{p\}$ separate $p$ from $D$. Conversely, for
each point $x$ of a countable closed discrete set $E$, take disjoint
open sets $U_x,V_x$ containing $x$ and $E\setminus\{x\}$ respectively.
Index $E$ by a subset of $\mathbb N$ and intersect each $U_x$ with the
finitely many $V_y$ for $y$ preceding $x$.

## Motivation

If $X$ has [compact point closures](compact-point-closures.md), then
[so does $Q$](../theorems/kolmogorov-quotient-compact-point-closures.md).
Thus every point of $Q$ [specialises to a closed point](../theorems/compact-point-closures-closed-specialisations.md).
Countable separation makes
that point unique and makes it
[vary continuously on sequential domains](../theorems/closed-specialisations-countable-discrete.md).
Using $Q$ allows this argument to apply even when $X$ itself has no closed points.
