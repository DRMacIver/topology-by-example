---
name: 'Quadratic Julia sets are perfect'
status: lean
lean: TopologyByExample.perfect_juliaSet
order: 54
---
## Statement

For every parameter $c$, the Julia set $J_c$ is closed without
isolated points.

## Proof

It is closed as a frontier and contains
[two distinct points](short-cycles.md). For $c\in M$ it is
[connected](connectedness.md).
An isolated point would thus give a separation. For $c\notin M$
it is a [Cantor set](cantor.md), which has no isolated points. $\blacksquare$
