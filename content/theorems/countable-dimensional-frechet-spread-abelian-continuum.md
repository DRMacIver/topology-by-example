---
name: Continuum bound for countable-dimensional Fréchet–Urysohn spaces of countable spread with an abelian homeomorphism group
kind: implication
hypotheses: [countable-dimensional, countable-spread, frechet-urysohn, abelian-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SpreadDimension.frechet_abelian
lean_proof: "@TopologyByExample.SpreadDimension.frechet_abelian X t h1 h2 h3 h4"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space of
[countable spread](../properties/countable-spread.md) with
[an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Three indistinguishable points would admit two transpositions that
preserve every open set but do not commute. Thus each class of
indistinguishable points has at most two members.
Apply the [bound for countable classes](countable-dimensional-frechet-spread-small-classes.md).
$\blacksquare$
