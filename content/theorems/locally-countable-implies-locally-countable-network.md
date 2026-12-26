---
name: "Local countability gives local countable networks"
kind: implication
hypotheses: [locally-countable]
conclusion: locally-countable-network
status: lean
lean: TopologyByExample.LocallyCountableSpace.network
---
## Statement

If $X$ is [locally countable](../properties/locally-countable.md), then $X$ [locally has a countable network](../properties/locally-countable-network.md).

## Proof

Choose a countable neighbourhood of each point. The singletons form a countable network for this neighbourhood. $\blacksquare$
