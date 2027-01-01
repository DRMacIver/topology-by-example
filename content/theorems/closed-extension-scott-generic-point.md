---
name: A Scott closed extension forces a generic point under convergent play
kind: transfer
operator: closed-extension
conditions: [arg1.nonempty]
clauses:
  - [~arg1.hyperconnected, ~result.scott, ~arg1.convergently-strongly-choquet, arg1.has-generic-point]
status: lean
lean: TopologyByExample.ClosedExtension.hasGenericPoint_of_scott
lean_proof: "fun h₁ h₂ h₃ ↦ @TopologyByExample.ClosedExtension.hasGenericPoint_of_scott X _ _ h₁ h₂ h₃"
---
## Statement

Let $X$ be a nonempty [hyperconnected](../properties/hyperconnected.md)
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
space. If its [closed extension](../operators/closed-extension.md) has the
[Scott topology](../properties/scott.md), then $X$ has a
[generic point](../properties/has-generic-point.md).

## Proof

By [convergent play](convergent-choquet-directed-dense-set.md), the points
of countable character form a dense directed subset $D$ of $X$.
If $D$ has no upper bound in $X$, the new point is its supremum in
the extension. But the singleton consisting of the new point is open
and disjoint from $D$, contrary to Scott openness. Thus $D$ has an
upper bound in $X$, and its singleton has closure containing $D$,
hence all of $X$. $\blacksquare$
