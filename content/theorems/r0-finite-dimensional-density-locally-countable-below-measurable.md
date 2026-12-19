---
name: A bound below every measurable cardinal for locally countable finite-dimensional R₀ spaces
kind: implication
hypotheses: [r0, finite-dimensional, locally-countable, density-at-most-c]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.dimension_local
lean_proof: "@TopologyByExample.BelowMeasurable.dimension_local X t h1 h2 h3 h4"
---
## Statement

Every [locally countable](../properties/locally-countable.md) [finite-dimensional](../properties/finite-dimensional.md)
[R₀](../properties/r0.md)
space of [density at most the continuum](../properties/density-at-most-c.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

A countable neighbourhood of a point contains every point topologically
indistinguishable from it. Thus each class is countable.

Apply the [bound for finite-dimensional R₀ spaces with countable classes](r0-finite-dimensional-density-countable-classes-below-measurable.md).
$\blacksquare$
