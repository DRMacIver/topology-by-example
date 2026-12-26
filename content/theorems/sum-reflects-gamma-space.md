---
name: The γ property on summands
kind: transfer
operator: sum
clauses:
  - [~result.gamma-space, arg1.gamma-space]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.left_of_sum
---
## Statement

If the [sum](../operators/sum.md) $X\sqcup Y$ has [the Gerlits–Nagy γ property](../properties/gamma-space.md), then so
does $X$. The same holds for $Y$.

## Proof

Each inclusion is a [closed embedding](gamma-space-inducing-closed-range.md), since
the other summand is open. $\blacksquare$
