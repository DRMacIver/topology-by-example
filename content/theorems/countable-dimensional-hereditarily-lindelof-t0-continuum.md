---
name: Continuum bound for countable-dimensional hereditarily Lindelöf spaces with $T_0$ separation
kind: implication
hypotheses: [countable-dimensional, hereditarily-lindelof, t0]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SpreadDimension.lindelof_t0
lean_proof: "@TopologyByExample.SpreadDimension.lindelof_t0 X t h1 h2 h3"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space with
[$T_0$ separation](../properties/t0.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

The $T_0$ property makes every class of indistinguishable points a singleton.
Apply the [bound for countable classes](countable-dimensional-hereditarily-lindelof-small-classes.md).
$\blacksquare$
