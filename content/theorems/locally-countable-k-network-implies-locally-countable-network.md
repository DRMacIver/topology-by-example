---
name: "A local countable $k$-network gives a local countable network"
kind: implication
hypotheses: [locally-countable-k-network]
conclusion: locally-countable-network
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.network
---
## Statement

If $X$ [locally has a countable $k$-network](../properties/locally-countable-k-network.md), then $X$ [locally has a countable network](../properties/locally-countable-network.md).

## Proof

Each $k$-network is a network. Apply the finite covering condition to
a singleton inside an open set and take any member covering that point. $\blacksquare$
