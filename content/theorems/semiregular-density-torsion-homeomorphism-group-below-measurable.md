---
name: A bound below every measurable cardinal for semiregular spaces with a torsion homeomorphism group
kind: implication
hypotheses: [semiregular, torsion-homeomorphism-group, density-at-most-c]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.semiregular_torsion
lean_proof: "@TopologyByExample.BelowMeasurable.semiregular_torsion X t h1 h2 h3"
---
## Statement

Every [semiregular](../properties/semiregular.md)
space of [density at most the continuum](../properties/density-at-most-c.md)
with [a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

If one class of topologically indistinguishable points were infinite,
choose distinct members indexed by $\mathbb Z$. Shifting the indices by
one and fixing all other points preserves every open set. The resulting
homeomorphism would have infinite order. Thus each class is finite.

Apply the [bound for semiregular spaces with countable classes](semiregular-density-countable-classes-below-measurable.md).
$\blacksquare$
