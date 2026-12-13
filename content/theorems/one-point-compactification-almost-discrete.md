---
name: The one-point compactification of an infinite discrete space is almost discrete
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.discrete, arg1.finite, result.almost-discrete]
status: lean
lean: TopologyByExample.OnePointActions.almostDiscrete
lean_proof: "fun hd ↦ or_iff_not_imp_left.mpr (TopologyByExample.OnePointActions.almostDiscrete hd)"
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) $X^*$ of an infinite [discrete](../properties/discrete.md)
space $X$ is [almost discrete](../properties/almost-discrete.md).

## Proof

Every original point remains isolated. The neighbourhoods of $\infty$
contain all but finitely many points of $X$, since the compact subsets
of a discrete space are finite. Thus $\infty$ is not isolated. $\blacksquare$
