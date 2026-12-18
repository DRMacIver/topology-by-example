---
name: Compact subsets of a leaf limit extension over an anticompact space
kind: transfer
operator: leaf-limit
clauses:
  - [~arg1.anticompact, result.coherent]
status: lean
lean: TopologyByExample.LeafLimit.embedding
lean_proof: 'fun h ↦ by let := h; exact inferInstance'
---
## Statement

The [leaf limit extension](../operators/leaf-limit.md) of an anticompact
space is coherent.

## Proof

A compact set missing the tip is finite. Indeed, away from the tip the
projection sending $x$ and $x'$ to $x$ is continuous. Its image of a
compact set is finite by anticompactness, and its fibres are finite.

A set containing the tip is compact exactly when it contains only
finitely many original points. Necessity follows because $X$ is closed
and anticompact. For sufficiency, a cover member containing the tip
leaves only finitely many points uncovered.

These descriptions show that the intersection of any two compact sets
is compact. $\blacksquare$
