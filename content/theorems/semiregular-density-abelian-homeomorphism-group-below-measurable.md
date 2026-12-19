---
name: A bound below every measurable cardinal for semiregular spaces with an abelian homeomorphism group
kind: implication
hypotheses: [semiregular, abelian-homeomorphism-group, density-at-most-c]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.semiregular_abelian
lean_proof: "@TopologyByExample.BelowMeasurable.semiregular_abelian X t h1 h2 h3"
---
## Statement

Every [semiregular](../properties/semiregular.md)
space of [density at most the continuum](../properties/density-at-most-c.md)
with [an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

Any permutation within one class of topologically indistinguishable
points extends by the identity to a homeomorphism, since it preserves
all opens. A class containing three points would therefore give two
noncommuting transpositions. Thus each class has at most two points.

Apply the [bound for semiregular spaces with countable classes](semiregular-density-countable-classes-below-measurable.md).
$\blacksquare$
