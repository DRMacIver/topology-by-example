---
name: A space with at least three points has at least two
kind: implication
hypotheses: [at-least-three-points]
conclusion: ~subsingleton
status: lean
lean: TopologyByExample.SmallCardinalities.not_subsingleton
cross_ids:
  pi-base: [T000428]
---
## Statement

A space with [at least three points](../properties/at-least-three-points.md)
cannot have [at most one point](../properties/subsingleton.md).

## Proof

Two of the three distinct points form a distinct pair. $\blacksquare$
