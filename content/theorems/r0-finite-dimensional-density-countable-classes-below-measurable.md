---
name: Finite-dimensional R₀ spaces with countable classes of indistinguishable points
kind: general
concerns:
  operators: [kolmogorov-quotient]
  properties: [r0, finite-dimensional, density-at-most-c, below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.dimension_of_small_classes
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[R₀](../properties/r0.md) and of
[density at most the continuum](../properties/density-at-most-c.md).
If each class of topologically indistinguishable points is countable,
then $X$ has
[cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[T₁](kolmogorov-quotient-r0.md) and has the
[same covering dimension](kolmogorov-quotient-covering-dimension.md).
It has a dense set of size at most $\mathfrak c$ by projecting one
from $X$. Thus the
[finite-dimensional T₁ bound](t1-finite-dimensional-density-below-measurable.md)
applies to the quotient. Since each fibre of the projection is countable,
the [same bound holds on $X$](below-measurable-countable-fibres.md).
$\blacksquare$
