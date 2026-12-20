---
name: Continuum bound for countable-dimensional hereditarily Lindelöf spaces with a torsion homeomorphism group
kind: implication
hypotheses: [countable-dimensional, hereditarily-lindelof, torsion-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SpreadDimension.lindelof_torsion
lean_proof: "@TopologyByExample.SpreadDimension.lindelof_torsion X t h1 h2 h3"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space with
[a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

In an infinite class of indistinguishable points, choose distinct
$x_n$ for $n\in\mathbb Z$. The shift $x_n\mapsto x_{n+1}$, fixing
the other points, would preserve every open set and have infinite
order. Hence each class is finite.
Apply the [bound for countable classes](countable-dimensional-hereditarily-lindelof-small-classes.md).
$\blacksquare$
