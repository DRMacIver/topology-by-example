---
name: The δ property on summands
kind: transfer
operator: sum
clauses:
  - [~result.delta-space, arg1.delta-space]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.left_of_sum
---
## Statement

If the [sum](../operators/sum.md) $X\sqcup Y$ has [the Gerlits–Nagy δ property](../properties/delta-space.md), then so
does $X$. The same holds for $Y$.

## Proof

Each inclusion is a [closed embedding](delta-space-inducing-closed-range.md), since
the other summand is open. $\blacksquare$
