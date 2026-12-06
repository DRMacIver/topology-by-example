---
name: One-point compactification reflects sequentiality
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.sequential, arg1.sequential]
status: lean
lean: TopologyByExample.CompactHausdorff.onePoint_sequential_reflection
lean_proof: "fun _ ↦ TopologyByExample.CompactHausdorff.onePoint_sequential_reflection"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $\alpha(X)$ is [sequential](../properties/sequential.md), then so is $X$.

## Proof

Open subspaces of sequential spaces are sequential, and $X$ embeds as an open subspace of $\alpha(X)$. $\blacksquare$
