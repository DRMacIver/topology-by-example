---
name: Continuum bound for countable-dimensional Fréchet–Urysohn spaces of countable spread with $T_0$ separation
kind: implication
hypotheses: [countable-dimensional, countable-spread, frechet-urysohn, t0]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SpreadDimension.frechet_t0
lean_proof: "@TopologyByExample.SpreadDimension.frechet_t0 X t h1 h2 h3 h4"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space of
[countable spread](../properties/countable-spread.md) with
[$T_0$ separation](../properties/t0.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

The $T_0$ property makes every class of indistinguishable points a singleton.
Apply the [bound for countable classes](countable-dimensional-frechet-spread-small-classes.md).
$\blacksquare$
