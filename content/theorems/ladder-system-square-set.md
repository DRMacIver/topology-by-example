---
name: 'Bounded ladders from a square sequence'
kind: general
concerns:
  properties: [metrizable]
axioms: [square-omega-one]
status: lean
lean: TopologyByExample.LadderSystems.square_ladders
---
## Statement

Assume [closure-free square](../axioms/square-omega-one.md).
There is a stationary set $S\subseteq\omega_2$ of ordinals of
countable cofinality such that, for any
[labelled ladders](ladder-system-ordinals.md) on $S$,
each bounded initial family admits pairwise disjoint tails.

## Proof

Use the [stationary set](ladder-system-sparse.md) with at most
one tip approached from below by each $C_\gamma$ below its
index $\gamma$. The sets $C_\gamma$ are cofinal in $\gamma$
and thus give the [required gaps](ladder-system-gaps.md)
with at most one exception at each stage. $\blacksquare$
