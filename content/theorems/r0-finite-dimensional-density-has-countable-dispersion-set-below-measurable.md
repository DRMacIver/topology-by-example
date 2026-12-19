---
name: A bound below every measurable cardinal for finite-dimensional R₀ spaces with a countable dispersion set
kind: implication
hypotheses: [r0, finite-dimensional, has-countable-dispersion-set, density-at-most-c]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.dimension_dispersion
lean_proof: "@TopologyByExample.BelowMeasurable.dimension_dispersion X t h1 h2 h3 h4"
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[R₀](../properties/r0.md)
space of [density at most the continuum](../properties/density-at-most-c.md)
with [a countable dispersion set](../properties/has-countable-dispersion-set.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

Any two indistinguishable points form a connected subspace.
After deleting the dispersion set, at most one point from each class
of indistinguishable points can remain. Thus every class is countable.

Apply the [bound for finite-dimensional R₀ spaces with countable classes](r0-finite-dimensional-density-countable-classes-below-measurable.md).
$\blacksquare$
