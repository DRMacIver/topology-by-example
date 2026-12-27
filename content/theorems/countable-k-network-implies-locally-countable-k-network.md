---
name: "A countable $k$-network implies local countable $k$-networks"
kind: implication
hypotheses: [countable-k-network]
conclusion: locally-countable-k-network
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.of_global
---
## Statement

If $X$ [has a countable $k$-network](../properties/countable-k-network.md), then $X$ [locally has a countable $k$-network](../properties/locally-countable-k-network.md).

## Proof

Take $X$ itself as a neighbourhood of every point. $\blacksquare$
