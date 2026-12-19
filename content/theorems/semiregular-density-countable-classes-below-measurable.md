---
name: Semiregular spaces with countable classes of indistinguishable points
kind: general
concerns:
  operators: [kolmogorov-quotient]
  properties: [semiregular, density-at-most-c, below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.semiregular_of_small_classes
---
## Statement

Let $X$ be [semiregular](../properties/semiregular.md) and of
[density at most the continuum](../properties/density-at-most-c.md).
If each class of topologically indistinguishable points is countable,
then $X$ has
[cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is T₀
and [semiregular](kolmogorov-quotient-semiregular.md). The image of
a dense set is dense in the quotient, so the
[bound for semiregular T₀ spaces](t0-semiregular-density-at-most-c-implies-below-measurable.md)
applies. The quotient map has
[countable fibres](below-measurable-countable-fibres.md) by hypothesis,
so the bound passes to $X$. $\blacksquare$
