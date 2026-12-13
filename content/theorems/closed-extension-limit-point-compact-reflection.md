---
name: Limit-point compactness and closed extensions
kind: transfer
operator: closed-extension
clauses:
  - [~result.limit-point-compact, arg1.limit-point-compact]
status: lean
lean: TopologyByExample.ClosedExtension.limitPoint_reflect
---
## Statement

If the [closed extension](../operators/closed-extension.md) $X^+$ is [limit-point compact](../properties/limit-point-compact.md), then $X$ is limit-point compact.

## Proof

Take an infinite subset of $X$. An accumulation point in the extension lies in the closed subspace $X$. Every relative neighbourhood of that point still contains a member of the subset different from the point itself. $\blacksquare$
