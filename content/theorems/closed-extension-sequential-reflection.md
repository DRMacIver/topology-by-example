---
name: Sequentiality and closed extensions
kind: transfer
operator: closed-extension
clauses:
  - [~result.sequential, arg1.sequential]
lean_proof: "fun _ ↦ TopologyByExample.ClosedExtension.sequential_reflect"
status: lean
lean: TopologyByExample.ClosedExtension.sequential_reflect
---
## Statement

If the [closed extension](../operators/closed-extension.md) $X^+$ is [sequential](../properties/sequential.md), then $X$ is sequential.

## Proof

The old space is closed. A sequentially closed subset of it is sequentially closed in the extension, since limits stay in the old space and convergence there agrees with ambient convergence. Sequentiality makes this subset closed in the extension and hence in $X$. $\blacksquare$
