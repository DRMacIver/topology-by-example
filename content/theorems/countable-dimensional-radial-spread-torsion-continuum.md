---
name: Continuum bound for countable-dimensional radial spaces of countable spread with a torsion homeomorphism group
kind: implication
hypotheses: [countable-spread, radial, countable-dimensional, torsion-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.RadialSpread.cardinality_torsion
lean_proof: "@TopologyByExample.RadialSpread.cardinality_torsion X t h1 h2 h3 h4"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[radial](../properties/radial.md) space of
[countable spread](../properties/countable-spread.md) with
[a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

In an infinite class of indistinguishable points, choose distinct
$x_n$ for $n\in\mathbb Z$. The shift $x_n\mapsto x_{n+1}$, fixing
the other points, would preserve every open set and have infinite
order. Hence each class is finite.
The [radial bound for countable classes](countable-dimensional-radial-spread-small-classes.md)
now applies. $\blacksquare$
