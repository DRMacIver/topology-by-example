---
name: The γ property and a countable summand
kind: transfer
operator: sum
clauses:
  - [~arg1.gamma-space, ~arg2.countable, result.gamma-space]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.sum_countable
---
## Statement

If $X$ has [the Gerlits–Nagy γ property](../properties/gamma-space.md) and $Y$ is [countable](../properties/countable.md),
then $X\sqcup Y$ has the same property. The same holds with the summands exchanged.

## Proof

For nonempty $X$, the inclusion of $X$ and the constant maps to points
of $Y$ cover the sum by their ranges. Use
[preservation under countably many images](gamma-space-countable-images.md).
If $X$ is empty, the sum is countable and hence has the
[γ property](strategically-rothberger-implies-gamma-space.md). $\blacksquare$
