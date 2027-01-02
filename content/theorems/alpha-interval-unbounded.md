---
name: 'An uncountable indexed family of increasing functions omitting intervals is unbounded'
kind: general
status: lean
lean: TopologyByExample.Alpha.OmitsIntervals.unbounded
---
## Statement

Let $I$ be uncountable. If a family $(x_i)_{i\in I}$ of
strictly increasing functions $\mathbb N\to\mathbb N$
[omits intervals](alpha-interval-lower.md), then its range
$\{x_i\mid i\in I\}$ is [unbounded for eventual domination](bounding-dominating-splitting-numbers.md).

## Proof

Given a proposed bound $g$, put $z(k)=k+\max_{j\le k}g(j)$.
This strictly increasing function majorises $g$ pointwise.
The [common lower bound theorem](alpha-interval-lower.md)
gives a function $t$ exceeding $z$ infinitely often with
$t\le^*x_i$ for all but countably many $i$. Choose one such
$i$ by uncountability. If $x_i\le^*g$, then $t\le^*z$, a
contradiction. $\blacksquare$

Together with [eventually different choices](alpha-interval-choices.md)
this yields [failure of the full transversal dichotomy](alpha-interval-full.md)
for the compactified branches of a generalised tower.
