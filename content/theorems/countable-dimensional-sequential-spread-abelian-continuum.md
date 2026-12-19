---
name: Continuum bound for countable-dimensional sequential spaces of countable spread with an abelian homeomorphism group
kind: implication
hypotheses: [sequential, countable-dimensional, countable-spread, abelian-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SpreadDimension.sequential_abelian
lean_proof: "@TopologyByExample.SpreadDimension.sequential_abelian X t h1 h2 h3 h4"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[sequential](../properties/sequential.md) space of
[countable spread](../properties/countable-spread.md) with
[an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Three indistinguishable points would admit two transpositions that
preserve every open set but do not commute. Thus each class of
indistinguishable points has at most two members.
Apply the [bound for countable classes](countable-dimensional-sequential-spread-small-classes.md).
$\blacksquare$
