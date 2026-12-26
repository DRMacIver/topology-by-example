---
name: "A countable network implies local countable networks"
kind: implication
hypotheses: [countable-network]
conclusion: locally-countable-network
status: lean
lean: TopologyByExample.LocallyCountableNetwork.of_global
---
## Statement

If $X$ [has a countable network](../properties/countable-network.md), then $X$ [locally has a countable network](../properties/locally-countable-network.md).

## Proof

Take $X$ itself as a neighbourhood of every point. $\blacksquare$
