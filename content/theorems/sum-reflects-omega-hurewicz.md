---
name: Hurewicz finite powers on summands
kind: transfer
operator: sum
clauses:
  - [~result.omega-hurewicz, arg1.omega-hurewicz]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.left_of_sum
---
## Statement

If the [sum](../operators/sum.md) $X\sqcup Y$ has [the Hurewicz property in all finite powers](../properties/omega-hurewicz.md), then so
does $X$. The same holds for $Y$.

## Proof

Each inclusion is a [closed embedding](omega-hurewicz-inducing-closed-range.md), since
the other summand is open. $\blacksquare$
