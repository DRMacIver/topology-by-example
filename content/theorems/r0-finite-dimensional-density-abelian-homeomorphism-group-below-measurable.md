---
name: A bound below every measurable cardinal for finite-dimensional R₀ spaces with an abelian homeomorphism group
kind: implication
hypotheses: [r0, finite-dimensional, abelian-homeomorphism-group, density-at-most-c]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.dimension_abelian
lean_proof: "@TopologyByExample.BelowMeasurable.dimension_abelian X t h1 h2 h3 h4"
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[R₀](../properties/r0.md)
space of [density at most the continuum](../properties/density-at-most-c.md)
with [an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

Any permutation within one class of topologically indistinguishable
points extends by the identity to a homeomorphism, since it preserves
all opens. A class containing three points would therefore give two
noncommuting transpositions. Thus each class has at most two points.

Apply the [bound for finite-dimensional R₀ spaces with countable classes](r0-finite-dimensional-density-countable-classes-below-measurable.md).
$\blacksquare$
