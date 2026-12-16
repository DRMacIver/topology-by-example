---
name: Topology of the evaluation span
kind: transfer
operator: evaluation-span
clauses:
  - [result.connected]
  - [result.locally-path-connected]
  - [result.t2]
  - [result.regular]
status: lean
lean: TopologyByExample.EvaluationSpan.connected
lean_proof: "⟨TopologyByExample.EvaluationSpan.connected, TopologyByExample.EvaluationSpan.locallyPathConnected, inferInstance, inferInstance⟩"
---
## Statement

The [evaluation span](../operators/evaluation-span.md) is connected, locally path connected, Hausdorff and regular.
Indeed it is a linear subspace of a product of real lines. Line segments
connect any pair of points and convex neighbourhoods form a local base.
