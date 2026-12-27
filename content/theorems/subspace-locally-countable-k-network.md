---
name: "Local countable $k$-networks in subspaces"
kind: general
concerns: {properties: [locally-countable-k-network, countable-k-network]}
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.of_embedding
---
## Statement

If $X$ [locally has a countable $k$-network](../properties/locally-countable-k-network.md), then every subspace of $X$
[locally has a countable $k$-network](../properties/locally-countable-k-network.md).

## Proof

Intersect a chosen neighbourhood with the subspace and restrict
the $k$-network to this intersection. Its compact sets are still
compact in the original neighbourhood. Each open set in the intersection
is the trace of an open set there, so a finite cover by network members
restricts to the required finite cover. $\blacksquare$
