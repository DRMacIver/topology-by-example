---
name: A bound below every measurable cardinal for finite-dimensional R₀ spaces with a torsion homeomorphism group
kind: implication
hypotheses: [r0, finite-dimensional, torsion-homeomorphism-group, density-at-most-c]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.dimension_torsion
lean_proof: "@TopologyByExample.BelowMeasurable.dimension_torsion X t h1 h2 h3 h4"
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[R₀](../properties/r0.md)
space of [density at most the continuum](../properties/density-at-most-c.md)
with [a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

If one class of topologically indistinguishable points were infinite,
choose distinct members indexed by $\mathbb Z$. Shifting the indices by
one and fixing all other points preserves every open set. The resulting
homeomorphism would have infinite order. Thus each class is finite.

Apply the [bound for finite-dimensional R₀ spaces with countable classes](r0-finite-dimensional-density-countable-classes-below-measurable.md).
$\blacksquare$
