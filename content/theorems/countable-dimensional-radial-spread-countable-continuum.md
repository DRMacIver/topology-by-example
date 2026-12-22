---
name: Continuum bound for countable-dimensional radial spaces of countable spread with countably many homeomorphisms
kind: implication
hypotheses: [countable-spread, radial, countable-dimensional, countable-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.RadialSpread.cardinality_countable
lean_proof: "@TopologyByExample.RadialSpread.cardinality_countable X t h1 h2 h3 h4"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[radial](../properties/radial.md) space of
[countable spread](../properties/countable-spread.md) with
[countably many homeomorphisms](../properties/countable-homeomorphism-group.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Swapping two indistinguishable points gives a homeomorphism.
Each class therefore lies in a countable orbit.
The [radial bound for countable classes](countable-dimensional-radial-spread-small-classes.md)
now applies. $\blacksquare$
