---
name: Continuum bound for countable-dimensional Fréchet–Urysohn spaces of countable spread with a torsion homeomorphism group
kind: implication
hypotheses: [countable-dimensional, countable-spread, frechet-urysohn, torsion-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SpreadDimension.frechet_torsion
lean_proof: "@TopologyByExample.SpreadDimension.frechet_torsion X t h1 h2 h3 h4"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space of
[countable spread](../properties/countable-spread.md) with
[a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

In an infinite class of indistinguishable points, choose distinct
$x_n$ for $n\in\mathbb Z$. The shift $x_n\mapsto x_{n+1}$, fixing
the other points, would preserve every open set and have infinite
order. Hence each class is finite.
Apply the [bound for countable classes](countable-dimensional-frechet-spread-small-classes.md).
$\blacksquare$
