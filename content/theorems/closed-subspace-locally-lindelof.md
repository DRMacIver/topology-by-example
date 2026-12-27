---
name: "The local Lindelöf property in closed subspaces"
kind: general
concerns: {properties: [locally-lindelof, lindelof]}
status: lean
lean: TopologyByExample.LocallyLindelofSpace.of_closedEmbedding
---
## Statement

If $X$ is [locally Lindelöf](../properties/locally-lindelof.md), then every closed subspace of $X$
is [locally Lindelöf](../properties/locally-lindelof.md).

## Proof

Intersect a Lindelöf neighbourhood with the closed subspace. The
intersection is closed in the neighbourhood, hence Lindelöf. Indeed,
adjoin its complement to any open cover extended to the neighbourhood
and take a countable subcover. $\blacksquare$
