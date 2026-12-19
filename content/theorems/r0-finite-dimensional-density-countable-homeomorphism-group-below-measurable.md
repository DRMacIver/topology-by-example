---
name: A bound below every measurable cardinal for finite-dimensional R₀ spaces with a countable homeomorphism group
kind: implication
hypotheses: [r0, finite-dimensional, countable-homeomorphism-group, density-at-most-c]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.dimension_countable
lean_proof: "@TopologyByExample.BelowMeasurable.dimension_countable X t h1 h2 h3 h4"
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[R₀](../properties/r0.md)
space of [density at most the continuum](../properties/density-at-most-c.md)
with [a countable homeomorphism group](../properties/countable-homeomorphism-group.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

Fix a point $x$. For each point indistinguishable from $x$, the swap
with $x$ preserves every open set and hence is a homeomorphism.
Their values at $x$ distinguish these swaps, so the class of $x$
is countable.

Apply the [bound for finite-dimensional R₀ spaces with countable classes](r0-finite-dimensional-density-countable-classes-below-measurable.md).
$\blacksquare$
