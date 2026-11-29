---
name: Countable spaces are separable
kind: implication
hypotheses: [countable]
conclusion: separable
axioms: []
status: lean
lean: instance
cross_ids:
  mathlib: TopologicalSpace.Countable.to_separableSpace
---
## Statement

Every countable space is separable.

## Proof

The whole space is a countable dense subset of itself. $\blacksquare$
