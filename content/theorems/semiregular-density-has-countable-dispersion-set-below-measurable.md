---
name: A bound below every measurable cardinal for semiregular spaces with a countable dispersion set
kind: implication
hypotheses: [semiregular, has-countable-dispersion-set, density-at-most-c]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.semiregular_dispersion
lean_proof: "@TopologyByExample.BelowMeasurable.semiregular_dispersion X t h1 h2 h3"
---
## Statement

Every [semiregular](../properties/semiregular.md)
space of [density at most the continuum](../properties/density-at-most-c.md)
with [a countable dispersion set](../properties/has-countable-dispersion-set.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

Any two indistinguishable points form a connected subspace.
After deleting the dispersion set, at most one point from each class
of indistinguishable points can remain. Thus every class is countable.

Apply the [bound for semiregular spaces with countable classes](semiregular-density-countable-classes-below-measurable.md).
$\blacksquare$
