---
name: Continuum bound for countable-dimensional Fréchet–Urysohn spaces of countable spread with countably many homeomorphisms
kind: implication
hypotheses: [countable-dimensional, countable-spread, frechet-urysohn, countable-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SpreadDimension.frechet_countable
lean_proof: "@TopologyByExample.SpreadDimension.frechet_countable X t h1 h2 h3 h4"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space of
[countable spread](../properties/countable-spread.md) with
[countably many homeomorphisms](../properties/countable-homeomorphism-group.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Swapping two indistinguishable points gives a homeomorphism.
Each class therefore lies in a countable orbit.
Apply the [bound for countable classes](countable-dimensional-frechet-spread-small-classes.md).
$\blacksquare$
