---
name: A bound below every measurable cardinal for locally countable semiregular spaces
kind: implication
hypotheses: [semiregular, locally-countable, density-at-most-c]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.semiregular_local
lean_proof: "@TopologyByExample.BelowMeasurable.semiregular_local X t h1 h2 h3"
---
## Statement

Every [locally countable](../properties/locally-countable.md) [semiregular](../properties/semiregular.md)
space of [density at most the continuum](../properties/density-at-most-c.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

A countable neighbourhood of a point contains every point topologically
indistinguishable from it. Thus each class is countable.

Apply the [bound for semiregular spaces with countable classes](semiregular-density-countable-classes-below-measurable.md).
$\blacksquare$
