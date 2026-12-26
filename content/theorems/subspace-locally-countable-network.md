---
name: "Local countable networks in subspaces"
kind: general
concerns: {properties: [locally-countable-network, countable-network]}
status: lean
lean: TopologyByExample.LocallyCountableNetwork.of_embedding
---
## Statement

If $X$ [locally has a countable network](../properties/locally-countable-network.md), then every subspace of $X$
[locally has a countable network](../properties/locally-countable-network.md).

## Proof

Intersect a chosen neighbourhood with the subspace. The traces
of the network members form a countable network for the intersection,
since each relatively open set is a trace of an open set. $\blacksquare$
