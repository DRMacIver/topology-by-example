---
name: Continuum bound for countable-dimensional hereditarily Lindelöf spaces with a countable dispersion set
kind: implication
hypotheses: [countable-dimensional, hereditarily-lindelof, has-countable-dispersion-set]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SpreadDimension.lindelof_dispersion
lean_proof: "@TopologyByExample.SpreadDimension.lindelof_dispersion X t h1 h2 h3"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space with
[a countable dispersion set](../properties/has-countable-dispersion-set.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Two indistinguishable points form a connected subspace.
Each class therefore has at most one point outside the countable
dispersion set and is countable.
Apply the [bound for countable classes](countable-dimensional-hereditarily-lindelof-small-classes.md).
$\blacksquare$
