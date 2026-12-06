---
name: One-point compactification reflects radiality
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.radial, arg1.radial]
status: lean
lean: TopologyByExample.CompactHausdorff.onePoint_radial_reflection
lean_proof: "fun _ ↦ TopologyByExample.CompactHausdorff.onePoint_radial_reflection"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $\alpha(X)$ is [radial](../properties/radial.md), then so is $X$.

## Proof

Radiality is hereditary to subspaces, and $X$ embeds into $\alpha(X)$. $\blacksquare$
