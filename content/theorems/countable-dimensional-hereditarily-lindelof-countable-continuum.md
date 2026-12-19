---
name: Continuum bound for countable-dimensional hereditarily Lindelöf spaces with countably many homeomorphisms
kind: implication
hypotheses: [countable-dimensional, hereditarily-lindelof, countable-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SpreadDimension.lindelof_countable
lean_proof: "@TopologyByExample.SpreadDimension.lindelof_countable X t h1 h2 h3"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space with
[countably many homeomorphisms](../properties/countable-homeomorphism-group.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Swapping two indistinguishable points gives a homeomorphism.
Each class therefore lies in a countable orbit.
Apply the [bound for countable classes](countable-dimensional-hereditarily-lindelof-small-classes.md).
$\blacksquare$
