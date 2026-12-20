---
name: Continuum bound for countable-dimensional radial spaces of countable spread with an abelian homeomorphism group
kind: implication
hypotheses: [countable-spread, radial, countable-dimensional, abelian-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.RadialSpread.cardinality_abelian
lean_proof: "@TopologyByExample.RadialSpread.cardinality_abelian X t h1 h2 h3 h4"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[radial](../properties/radial.md) space of
[countable spread](../properties/countable-spread.md) with
[an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Three indistinguishable points would admit two transpositions that
preserve every open set but do not commute. Thus each class of
indistinguishable points has at most two members.
The [radial bound for countable classes](countable-dimensional-radial-spread-small-classes.md)
now applies. $\blacksquare$
