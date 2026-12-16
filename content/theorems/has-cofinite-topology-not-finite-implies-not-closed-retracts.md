---
name: 'A nonclosed retract of an infinite cofinite space'
kind: implication
hypotheses: [has-cofinite-topology, ~finite]
conclusion: ~closed-retracts
status: lean
lean: TopologyByExample.HasCofiniteTopology.not_closed_retracts
cross_ids:
  pi-base: [T000781]
---
## Statement

An infinite space with the cofinite topology has a retract that is not closed.

## Proof

Choose two distinct points $x,y$. Send $x$ to $y$ and fix all other
points. The inverse image of a cofinite set omits at most one additional
point, so this map is continuous. It retracts the space onto the
complement of $x$, an infinite proper subset and hence not closed.
$\blacksquare$
