---
name: Continuum bound for countable-dimensional hereditarily Lindelöf spaces with an abelian homeomorphism group
kind: implication
hypotheses: [countable-dimensional, hereditarily-lindelof, abelian-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SpreadDimension.lindelof_abelian
lean_proof: "@TopologyByExample.SpreadDimension.lindelof_abelian X t h1 h2 h3"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space with
[an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Three indistinguishable points would admit two transpositions that
preserve every open set but do not commute. Thus each class of
indistinguishable points has at most two members.
Apply the [bound for countable classes](countable-dimensional-hereditarily-lindelof-small-classes.md).
$\blacksquare$
