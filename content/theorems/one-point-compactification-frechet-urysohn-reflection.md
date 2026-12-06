---
name: One-point compactification reflects Fréchet–Urysohn
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
status: lean
lean: TopologyByExample.CompactHausdorff.onePoint_frechetUrysohn_reflection
lean_proof: "fun _ ↦ TopologyByExample.CompactHausdorff.onePoint_frechetUrysohn_reflection"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $\alpha(X)$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), then so is $X$.

## Proof

The Fréchet–Urysohn property is hereditary to subspaces, and $X$ embeds into $\alpha(X)$. $\blacksquare$
