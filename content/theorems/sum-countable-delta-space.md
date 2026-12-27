---
name: The δ property and a countable summand
kind: transfer
operator: sum
clauses:
  - [~arg1.delta-space, ~arg2.countable, result.delta-space]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.sum_countable
---
## Statement

If $X$ has [the Gerlits–Nagy δ property](../properties/delta-space.md) and $Y$ is [countable](../properties/countable.md),
then $X\sqcup Y$ has the same property. The same holds with the summands exchanged.

## Proof

For nonempty $X$, the inclusion of $X$ and the constant maps to points
of $Y$ cover the sum by their ranges. Use
[preservation under countably many images](delta-space-countable-images.md).
If $X$ is empty, the sum is countable and hence has the
[γ property](strategically-rothberger-implies-gamma-space.md). The [δ property](gerlits-nagy-delta.md) follows. $\blacksquare$
