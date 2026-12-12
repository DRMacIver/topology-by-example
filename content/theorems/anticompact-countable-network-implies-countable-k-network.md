---
name: In an anticompact space a countable network is a countable $k$-network
kind: implication
hypotheses:
- anticompact
- countable-network
conclusion: countable-k-network
status: lean
lean: TopologyByExample.CountableKNetwork.of_anticompact
---
## Statement

Every [anticompact](../properties/anticompact.md) space with a [countable network](../properties/countable-network.md) has a [countable $k$-network](../properties/countable-k-network.md).

## Proof

Given a compact set $K$ inside an open set $U$, choose for each $x \in K$ a network member containing $x$ and contained in $U$. The resulting family is finite because $K$ is finite. $\blacksquare$
