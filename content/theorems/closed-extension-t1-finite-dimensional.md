---
name: Finite-dimensional closed extensions of T₁ spaces have finite base
kind: transfer
operator: closed-extension
clauses:
  - [~arg1.t1, ~result.finite-dimensional, arg1.finite]
status: lean
lean: TopologyByExample.ClosedExtension.finite_of_finiteDimensional
lean_proof: "fun h₁ h₂ ↦ by let := h₁; let := h₂; exact TopologyByExample.ClosedExtension.finite_of_finiteDimensional"
---
## Statement

If $X$ is [T₁](../properties/t1.md) and its
[closed extension](../operators/closed-extension.md) is
[finite-dimensional](../properties/finite-dimensional.md), then $X$ is
[finite](../properties/finite.md).

## Proof

Suppose the dimension is at most $n$. If $X$ contains $n+2$ distinct
points, all are closed in the extension. For each chosen point take
the complement of the other $n+1$ points. This gives an open cover,
and every member must retain its own point in any shrinking that
still covers. Every nonempty open set contains the new point, which
would therefore belong to all $n+2$ shrunk sets. $\blacksquare$
