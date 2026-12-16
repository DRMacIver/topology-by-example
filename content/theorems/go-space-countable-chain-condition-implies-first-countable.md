---
name: 'GO-spaces with the countable chain condition are first countable'
kind: implication
hypotheses: [go-space, countable-chain-condition]
conclusion: first-countable
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.first_of_ccc
cross_ids:
  pi-base: [T000278]
---
## Statement

Every GO-space with the countable chain condition is first countable.

## Proof

Suppose $x$ belongs to the closure of the points below it. Every
$a<x$ has a point strictly between it and $x$, since the strict upper
ray at $a$ is open. Strict rays are open by $T_1$ and the existence
of convex neighbourhood bases.

Choose a maximal disjoint family of open intervals $(a,b)$ with $b<x$
and at least two points each. For each $y<x$ some interval in the
family lies entirely above $y$. Indeed, if every member contained
a point at or below $y$, at most one could also contain points above
$y$ by convexity and disjointness. Beyond its upper endpoint, or
beyond $y$ if there is no such interval, a new interval with at least
two points could be added.

The family is countable, so choosing one point from each gives a
countable set cofinal below $x$. Thus countably many left tails
suffice to refine all convex neighbourhoods on the left. If $x$ is
not approached from below, one neighbourhood avoids that side.
The same reasoning on the right gives a countable base at $x$ by
combining the two traces with $\{x\}$.
$\blacksquare$
