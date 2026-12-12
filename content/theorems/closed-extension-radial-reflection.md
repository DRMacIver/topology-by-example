---
name: Radiality and closed extensions
kind: transfer
operator: closed-extension
clauses:
  - [~result.radial, arg1.radial]
lean_proof: "fun _ ↦ TopologyByExample.ClosedExtension.radial_reflect"
status: lean
lean: TopologyByExample.ClosedExtension.radial_reflect
---
## Statement

If the [closed extension](../operators/closed-extension.md) $X^+$ is [radial](../properties/radial.md), then $X$ is radial.

## Proof

Radiality is hereditary. A well-ordered net with terms and limit in a subspace converges there whenever it converges in the ambient space. $\blacksquare$
