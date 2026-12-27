---
name: "Dense isolated points in duplicates of $T_0$ spaces"
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~arg1.t0, result.dense-isolated-points]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.denseIsolated_of_t0
lean_proof: "fun h ↦ @TopologyByExample.AlexandroffDuplicate.denseIsolated_of_t0 _ _ h"
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md)
of a [$T_0$ space](../properties/t0.md) has
[dense isolated points](../properties/dense-isolated-points.md).

## Proof

Each nonempty finite open subspace is
[scattered](finite-t0-implies-scattered.md), so contains an
isolated point which is also isolated in the whole space.
Apply the [finite open set criterion](alexandroff-duplicate-dense-isolated-criterion.md). $\blacksquare$
