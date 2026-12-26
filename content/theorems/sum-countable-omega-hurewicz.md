---
name: Hurewicz finite powers and a countable summand
kind: transfer
operator: sum
clauses:
  - [~arg1.omega-hurewicz, ~arg2.countable, result.omega-hurewicz]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.sum_countable
---
## Statement

If $X$ has [the Hurewicz property in all finite powers](../properties/omega-hurewicz.md) and $Y$ is [countable](../properties/countable.md),
then $X\sqcup Y$ has the same property. The same holds with the summands exchanged.

## Proof

For nonempty $X$, the inclusion of $X$ and the constant maps to points
of $Y$ cover the sum by their ranges. Use
[preservation under countably many images](omega-hurewicz-countable-images.md).
If $X$ is empty, the sum is countable and hence has the
[γ property](strategically-rothberger-implies-gamma-space.md). Its [finite powers are Hurewicz](gamma-space-implies-omega-hurewicz.md). $\blacksquare$
