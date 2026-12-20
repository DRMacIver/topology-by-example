---
name: A bound below every measurable cardinal for semiregular spaces with a countable homeomorphism group
kind: implication
hypotheses: [semiregular, countable-homeomorphism-group, density-at-most-c]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.semiregular_countable
lean_proof: "@TopologyByExample.BelowMeasurable.semiregular_countable X t h1 h2 h3"
---
## Statement

Every [semiregular](../properties/semiregular.md)
space of [density at most the continuum](../properties/density-at-most-c.md)
with [a countable homeomorphism group](../properties/countable-homeomorphism-group.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

Fix a point $x$. For each point indistinguishable from $x$, the swap
with $x$ preserves every open set and hence is a homeomorphism.
Their values at $x$ distinguish these swaps, so the class of $x$
is countable.

Apply the [bound for semiregular spaces with countable classes](semiregular-density-countable-classes-below-measurable.md).
$\blacksquare$
