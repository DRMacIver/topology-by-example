---
name: 'Hyperconnectedness and ultraconnectedness obstruct biconnectedness'
kind: implication
hypotheses: [hyperconnected, ultraconnected, at-least-four-points]
conclusion: ~biconnected
status: lean
lean: TopologyByExample.SmallCardinalities.extremes
cross_ids:
  pi-base: [T000555]
---
## Statement

No hyperconnected ultraconnected space with at least four points is biconnected.

## Proof

Suppose such a space were biconnected. It would be
[$T_0$](biconnected-at-least-four-points-implies-t0.md).
Every open subspace is connected by hyperconnectedness, and every closed
subspace is connected by ultraconnectedness. Thus each open set or its
complement has at most one point.

At most one singleton is open, since nonempty open sets meet. Dually at most
one singleton is closed. Choose two distinct points whose singletons are
neither open nor closed. An open set distinguishing them would have to be
a singleton or have singleton complement, both impossible.
$\blacksquare$
