---
name: One-point compactification reflects countable tightness
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.countable-tightness, arg1.countable-tightness]
status: lean
lean: TopologyByExample.CompactHausdorff.onePoint_countableTightness_reflection
lean_proof: "fun _ ↦ TopologyByExample.CompactHausdorff.onePoint_countableTightness_reflection"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $\alpha(X)$ has [countable tightness](../properties/countable-tightness.md), then so does $X$.

## Proof

Countable tightness is hereditary to subspaces, and $X$ embeds into $\alpha(X)$. $\blacksquare$
