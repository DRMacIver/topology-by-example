---
name: Continuum bound for countable-dimensional radial spaces of countable spread with $T_0$ separation
kind: implication
hypotheses: [countable-spread, radial, countable-dimensional, t0]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.RadialSpread.cardinality_t0
lean_proof: "@TopologyByExample.RadialSpread.cardinality_t0 X t h1 h2 h3 h4"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[radial](../properties/radial.md) space of
[countable spread](../properties/countable-spread.md) with
[$T_0$ separation](../properties/t0.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

The $T_0$ property makes every class of indistinguishable points a singleton.
The [radial bound for countable classes](countable-dimensional-radial-spread-small-classes.md)
now applies. $\blacksquare$
